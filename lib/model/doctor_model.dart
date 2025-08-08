import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Doctor {
  final String uid;
  final String name;
  final String role;
  final int phoneNumber;
  final String fingerprint;
  final String email;
  final String password;

  const Doctor({
    required this.uid,
    required this.name,
    required this.role,
    required this.phoneNumber,
    required this.fingerprint,
    required this.email,
    required this.password,
  });
  static const empty = Doctor(
      uid: '',
      name: '',
      role: '',
      phoneNumber: 1234567890,
      fingerprint: '',
      email: '',
      password: '');
  Doctor copyWith({
    String? uid,
    String? name,
    String? role,
    int? phoneNumber,
    String? fingerprint,
    String? email,
    String? password,
  }) =>
      Doctor(
        uid: uid ?? this.uid,
        name: name ?? this.name,
        role: role ?? this.role,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        fingerprint: fingerprint ?? this.fingerprint,
        email: email ?? this.email,
        password: password ?? this.password,
      );

  factory Doctor.fromJson(String str) => Doctor.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Doctor.fromMap(Map<String, dynamic> json) => Doctor(
        uid: json['uid'],
        name: json["name"],
        role: json["role"],
        phoneNumber: json["phoneNumber"],
        fingerprint: json["fingerprint"],
        email: json["email"],
        password: json["password"],
      );

  factory Doctor.fromDocumentSnapshot(DocumentSnapshot doc) {
    Map json = doc.data() as Map;
    return Doctor(
      uid: doc.id,
      name: json["name"] ?? '',
      role: json["role"] ?? '',
      phoneNumber: json["phoneNumber"] ?? 0,
      fingerprint: json["fingerprint"] ?? '',
      email: json["email"] ?? '',
      password: json["password"] ?? '',
    );
  }
  Map<String, dynamic> toMap() => {
        "uid": uid,
        "name": name,
        "role": role,
        "phoneNumber": phoneNumber,
        "fingerprint": fingerprint,
        "email": email,
        "password": password,
      };

  @override
  String toString() {
    // TODO: implement toString
    return 'Email: $email, name: $name, role: $role';
  }
}

enum DoctorRole {
  superadmin,
  formFiller,
  historyChecker,
  dentalChecker;

  String get readableName {
    switch (this) {
      case DoctorRole.superadmin:
        return 'SUPERADMIN';
      case DoctorRole.formFiller:
        return 'FORMFILLER';
      case DoctorRole.historyChecker:
        return 'HISTORYCHECKER';
      case DoctorRole.dentalChecker:
        return 'DENTALCHECKER';
    }
  }
}
