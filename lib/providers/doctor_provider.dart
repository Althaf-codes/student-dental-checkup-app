import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';
import 'package:student_dental_record_app/repositories/doctor_repo.dart';
import 'package:student_dental_record_app/widgets/snackbar.dart';

class DoctorProvider extends ChangeNotifier {
  final DoctorRepository _doctorRepository = DoctorRepository();
  Doctor? _doctor;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get firebaseUser => _firebaseAuth.currentUser;
  // List<School> _school = [];
  // List<School> get school => _school;

  Doctor? get doctor => _doctor;
  Patient? _searchedPatient;
  Patient? get searchedPatient => _searchedPatient;

  void setDoctor(Doctor newdoctor) {
    _doctor = newdoctor;
    notifyListeners();
  }

  Future<bool> signInAndFetchDoctor(
      {required String email, required String password}) async {
    try {
      User? user =
          await _doctorRepository.signIn(email: email, password: password);
      if (user != null) {
        DocumentSnapshot doc =
            await _doctorRepository.getDoctorByEmailPassword(email, password);
        if (doc.exists) {
          _doctor = Doctor.fromDocumentSnapshot(doc);
          notifyListeners();
          return true;
        } else {
          await _doctorRepository.signOut();
          return false;
        }
      } else {
        throw Exception('Authentication failed');
      }
    } catch (e) {
      print('Error in sign-in: ${e.toString()}');
      return false;
    }
  }

  Future<bool> signupAndCreateDoctor(
      {required String email,
      required String password,
      required Doctor doctor}) async {
    try {
      User? user =
          await _doctorRepository.signUp(email: email, password: password);
      if (user != null) {
        doctor = doctor.copyWith(uid: user.uid);
        await _doctorRepository.createDoctor(doctor: doctor, uid: user.uid);
        notifyListeners();
        return true;
      } else {
        await _doctorRepository.signOut();
        return false;
      }
    } catch (e) {
      print('Error in sign-in: ${e.toString()}');

      return false;
      // throw Exception('Error in sign-in: ${e.toString()}');
    }
  }

  Future<void> getDoctor() async {
    try {
      print("its coming");
      DocumentSnapshot documentSnapshot = await _doctorRepository
          .getDoctorByUid(_firebaseAuth.currentUser!.uid);

      Doctor doctor = Doctor.fromDocumentSnapshot(documentSnapshot);
      print(doctor.toString());
      setDoctor(doctor);
    } catch (e) {
      throw Exception('Failed To Fetch : ${e.toString()}');
    }
  }

  Future<void> createSchool(
      {required School newSchool, required BuildContext context}) async {
    try {
      await _doctorRepository.createSchool(school: newSchool);
      if (context.mounted) {
        showSnackBar(context, 'School Added Successfully');
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
      }
    }
  }

  Future<List<School>> getRecentlyAddedSchool(
      {required BuildContext context}) async {
    try {
      List<School> schools = await _doctorRepository.getRecentSchool();
      return schools;
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
      }
      return [];
    }
  }

  Future<bool> createPatient(
      {required Patient patient, required BuildContext context}) async {
    try {
      await _doctorRepository.createPatient(patient: patient);
      if (context.mounted) {
        showSnackBar(context, 'Patient added successfully');
      }
      return true;
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
      }
      return false;
    }
  }

  Future<bool> updatePatient(
      {required Patient patient, required BuildContext context}) async {
    try {
      await _doctorRepository.updatePatient(patient: patient);
      _searchedPatient = patient;
      notifyListeners();

      if (context.mounted) {
        showSnackBar(context, 'Patient updated successfully');
      }
      return true;
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
      }
      return false;
    }
  }

  Future<void> findPatientById(
      {required int id, required BuildContext context}) async {
    try {
      List<Patient> patients = await _doctorRepository.findPatientById(id: id);
      if (patients.isEmpty) {
        _searchedPatient = Patient.empty;
      } else {
        _searchedPatient = patients.first;
      }
      notifyListeners();
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, e.toString());
        _searchedPatient = Patient.empty;
        notifyListeners();
      }
    }
  }

  Future<void> signOut() async {
    await _doctorRepository.signOut();
    _doctor = null;
  }

  // Future<bool> getDoctor() async {
  //   try {
  //     print("its coming");
  //     DocumentSnapshot documentSnapshot = await _doctorRepository
  //         .getDoctorByUid(_firebaseAuth.currentUser!.uid);

  //     Doctor doctor = Doctor.fromDocumentSnapshot(documentSnapshot);
  //     print(doctor.toString());
  //     setDoctor(doctor);
  //     return true;
  //   } catch (e) {
  //     print('Failed To Fetch : ${e.toString()}');

  //     // throw Exception('Failed To Fetch : ${e.toString()}');
  //     return false;
  //   }
  // }
}
