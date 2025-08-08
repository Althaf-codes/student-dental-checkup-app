import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class School {
  final String id;
  final String name;
  final int phoneNumber;
  final String address;
  final String region;
  final int totalStudentsCount;

  School(
      {required this.id,
      required this.name,
      required this.phoneNumber,
      required this.address,
      required this.region,
      required this.totalStudentsCount});

  School copyWith(
          {String? id,
          String? name,
          int? phoneNumber,
          String? address,
          String? region,
          int? totalStudentsCount}) =>
      School(
        id: id ?? this.id,
        name: name ?? this.name,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        address: address ?? this.address,
        region: region ?? this.region,
        totalStudentsCount: totalStudentsCount ?? this.totalStudentsCount,
      );

  factory School.fromJson(String str) => School.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory School.fromMap(Map<String, dynamic> json) => School(
      id: json["id"] ?? '',
      name: json["name"] ?? '',
      phoneNumber: json["phoneNumber"],
      address: json["Address"] ?? '',
      region: json["Region"] ?? '',
      totalStudentsCount: json["totalStudentsCount"] ?? 0);

  factory School.fromDocument(DocumentSnapshot doc) {
    Map json = doc.data() as Map;
    return School(
        id: json["id"] ?? '',
        name: json["name"] ?? '',
        phoneNumber: json["phoneNumber"],
        address: json["Address"] ?? '',
        region: json["Region"] ?? '',
        totalStudentsCount: json['totalStudentsCount'] ?? 0);
  }
  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "phoneNumber": phoneNumber,
        "Address": address,
        "Region": region,
        "timestamp": DateTime.now().toIso8601String(),
        "totalStudentsCount": totalStudentsCount
      };
}
