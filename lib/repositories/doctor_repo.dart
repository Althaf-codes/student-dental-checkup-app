import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';

import 'package:student_dental_record_app/services/auth_service.dart';
import 'package:student_dental_record_app/services/doctor_service.dart';

class DoctorRepository {
  final AuthService _authService = AuthService();
  final DoctorService _doctorService = DoctorService();

  Future<User?> signIn(
      {required String email, required String password}) async {
    return await _authService.signInWithEmailPassword(email, password);
  }

  Future<DocumentSnapshot> getDoctorByEmailPassword(
      String email, String password) async {
    return await _doctorService.getUserByEmailPassword(
        email: email, password: password);
  }

  Future<DocumentSnapshot> getDoctorByUid(String uid) async {
    return await _doctorService.getUserByUid(uid: uid);
  }

  Future<void> signOut() async {
    _authService.signOut();
  }

  Future<User?> signUp(
      {required String email, required String password}) async {
    return await _authService.signUpUser(email: email, password: password);
  }

  Future<void> createDoctor(
      {required Doctor doctor, required String uid}) async {
    return await _doctorService.createUser(doctorDetails: doctor, uid: uid);
  }

  Future<void> createSchool({required School school}) async {
    return await _doctorService.createSchool(school: school);
  }

  Future<List<School>> getRecentSchool() async {
    QuerySnapshot snapshot = await _doctorService.getRecentSchools();
    List<School> schools =
        snapshot.docs.map((ele) => School.fromDocument(ele)).toList();
    return schools;
  }

  Future<void> createPatient({required Patient patient}) async {
    return await _doctorService.createPatient(patient: patient);
  }

  Future<void> updatePatient({required Patient patient}) async {
    return await _doctorService.updatePatient(patient: patient);
  }

  Future<List<Patient>> findPatientById({required int id}) async {
    QuerySnapshot snapshot = await _doctorService.findPatientById(id: id);
    if (snapshot.docs.isEmpty) {
      return [];
    }
    List<Patient> patients =
        snapshot.docs.map((ele) => Patient.fromdocument(ele)).toList();
    return patients;
  }

  // Future<bool> signIn(
  //     {required String email,
  //     required String password,
  //     required BuildContext context}) async {
  //   try {
  //     UserCredential userCredential = await _firebaseAuth
  //         .signInWithEmailAndPassword(email: email, password: password);
  //     bool isValidUser =
  //         await _doctorService.checkUser(email: email, password: password);
  //     if (isValidUser) {
  //       Navigator.of(context)
  //           .push(MaterialPageRoute(builder: (context) => HomeScreen()));
  //     } else {}
  //     Doctor doctorModel = Doctor.empty;

  //     doctorModel = doctorModel.copyWith(
  //         email: email, uid: userCredential.user!.uid, password: password);

  //     return isValidUser;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
}
