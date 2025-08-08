import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';

class DoctorService {
  FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  // Future<Doctor> checkUser(
  //     {required String email, required String password}) async {
  //   CollectionReference doctorCollection =
  //       _firebaseFirestore.collection('doctors');
  //   await doctorCollection
  //       .where('email', isEqualTo: email)
  //       .where('password', isEqualTo: password)
  //       .get()
  //       .then((val) {
  //     Doctor doctor = Doctor.fromMap(val as Map<String, dynamic>);
  //   });
  //   return Doctor.empty;
  // }
  Future createUser(
      {required Doctor doctorDetails, required String uid}) async {
    await _firebaseFirestore
        .collection('doctors')
        .doc(uid)
        .set(doctorDetails.toMap(), SetOptions(merge: true));
  }

  Future<DocumentSnapshot> getUserByEmailPassword(
      {required String email, required String password}) async {
    try {
      QuerySnapshot querySnapshot = await _firebaseFirestore
          .collection('doctors')
          .where('email', isEqualTo: email)
          .where('password', isEqualTo: password)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first;
      } else {
        throw Exception('No doctor found with this email');
      }
    } catch (e) {
      throw Exception('Failed to fetch doctor: ${e.toString()}');
    }
  }

  Future<DocumentSnapshot> getUserByUid({required String uid}) async {
    try {
      DocumentSnapshot documentSnapshot =
          await _firebaseFirestore.collection('doctors').doc(uid).get();

      if (documentSnapshot.exists) {
        return documentSnapshot;
      } else {
        throw Exception('No doctor found with this email');
      }
    } catch (e) {
      throw Exception('Failed to fetch doctor: ${e.toString()}');
    }
  }

  Future createSchool({required School school}) async {
    try {
      CollectionReference collectionReference =
          _firebaseFirestore.collection('schools');
      QuerySnapshot snapshot =
          await collectionReference.where('id', isEqualTo: school.id).get();

      if (snapshot.docs.isEmpty) {
        await _firebaseFirestore.collection('schools').add(school.toMap());
      } else {
        throw Exception("The school with te same id exist");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<QuerySnapshot> getRecentSchools() async {
    try {
      QuerySnapshot data = await _firebaseFirestore
          .collection('schools')
          .orderBy('timestamp', descending: true)
          .limit(5)
          .get();
      return data;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future createPatient({required Patient patient}) async {
    try {
      CollectionReference collectionReference =
          _firebaseFirestore.collection('schools');
      QuerySnapshot snapshot = await collectionReference
          .where('id', isEqualTo: patient.schoolId)
          .get();
      CollectionReference patientReference =
          _firebaseFirestore.collection('patients');
      QuerySnapshot patientsnapshot = await patientReference
          .where('patientId', isEqualTo: patient.patientId)
          .get();

      if (patientsnapshot.docs.isEmpty) {
        if (snapshot.docs.isNotEmpty) {
          final docId = snapshot.docs.first.id;
          School school = School.fromDocument(snapshot.docs.first);

          await collectionReference.doc(docId).set(
              {'totalStudentsCount': school.totalStudentsCount + 1},
              SetOptions(merge: true));

          await patientReference.add(patient.toMap());
        } else {
          throw Exception("SchoolId does not match");
        }
      } else {
        throw Exception("Patient with same Id alreday exist");
      }

      // await _firebaseFirestore.collection('patients').add(patient.toMap());
    } catch (e) {
      rethrow;
    }
  }

  Future<QuerySnapshot> findPatientById({required int id}) async {
    try {
      QuerySnapshot data = await _firebaseFirestore
          .collection('patients')
          .where('patientId', isEqualTo: id)
          .get();
      print("the data length is ${data.docs.length}");
      return data;
    } catch (e) {
      rethrow;
    }
  }

  Future updatePatient({required Patient patient}) async {
    try {
      CollectionReference patientCollection =
          _firebaseFirestore.collection('patients');
      QuerySnapshot snapshot = await patientCollection
          .where('patientId', isEqualTo: patient.patientId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        String docId = snapshot.docs.first.id;
        print("The Doc Id is $docId");
        await patientCollection
            .doc(docId)
            .set(patient.toMap(), SetOptions(merge: true));

        print("the firebase update patient completed");
      } else {
        throw Exception('No Patient Found');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> testDentalDetails() async {
    try {
      CollectionReference patientCollection =
          _firebaseFirestore.collection('test');
      QuerySnapshot snapshot =
          await patientCollection.where('AB', isNotEqualTo: []).limit(10).get();

      if (snapshot.docs.isNotEmpty) {
        String docId = snapshot.docs.first.id;
        for (final doc in snapshot.docs) {
          print('------------------------');
          print(doc.data());
        }
        // print('The docId is $docId');
        // print(snapshot.docs.first.data());
      } else {
        throw Exception('No Patient Found');
      }

      // await _firebaseFirestore.collection('test').add({
      //   'patientDetails': {
      //     'AB': [48, 18],
      //     'AT': [32, 16],
      //     'C': [],
      //     'D': [],
      //     'DI': [],
      //     'ER': [],
      //     'F': [],
      //     '#': [],
      //     'M': [],
      //     'mo1': [],
      //     'mo2': [],
      //     'mo3': [],
      //     'RS': [],
      //     'TP': [],
      //     'EX': [],
      //     'R': [],
      //     'S': [],
      //     'PF': []
      //   }
      // });
    } catch (e) {
      print('The Error is ${e.toString()}');
    }
  }
}
