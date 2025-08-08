import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Patient {
  final String schoolId;
  final String schoolName;
  final int patientId;
  final String name;
  final int patientPhoneNo;
  final DateTime date;
  final int age;
  final String gender;
  final int height;
  final int weight;
  final bool? hasVisitedDentist;
  final String? noOfBrushingTimes;
  final String? brushingWith;
  final List<String>? habits;
  final List<String>? medicalHistory;
  final String? summary;
  final List<int>? ab;
  final List<int>? at;
  final List<int>? c;
  final List<int>? d;
  final List<int>? di;
  final List<int>? er;
  final List<int>? f;
  final List<int>? fracture;
  final List<int>? m;
  final List<int>? mo1;
  final List<int>? mo2;
  final List<int>? mo3;
  final List<int>? rs;
  final List<int>? tp;
  final List<int>? ex;
  final List<int>? r;
  final List<int>? s;
  final List<int>? pf;
  final bool hasFormFilled;
  final bool hasDentalHistoryFilled;
  final bool hasDentalCheckupDone;
  final bool? isAdult;

  const Patient(
      {required this.schoolId,
      required this.schoolName,
      required this.patientId,
      required this.name,
      required this.patientPhoneNo,
      required this.date,
      required this.age,
      required this.gender,
      required this.height,
      required this.weight,
      required this.hasVisitedDentist,
      required this.noOfBrushingTimes,
      required this.brushingWith,
      required this.habits,
      required this.medicalHistory,
      required this.summary,
      required this.ab,
      required this.at,
      required this.c,
      required this.d,
      required this.di,
      required this.er,
      required this.f,
      required this.fracture,
      required this.m,
      required this.mo1,
      required this.mo2,
      required this.mo3,
      required this.rs,
      required this.tp,
      required this.ex,
      required this.r,
      required this.s,
      required this.pf,
      required this.hasFormFilled,
      required this.hasDentalHistoryFilled,
      required this.hasDentalCheckupDone,
      required this.isAdult});
  static Patient empty = Patient(
      schoolId: '',
      schoolName: '',
      patientId: 0,
      name: '',
      patientPhoneNo: 0,
      date: DateTime.now(),
      age: 0,
      gender: '',
      height: 0,
      weight: 0,
      hasVisitedDentist: false,
      noOfBrushingTimes: '',
      brushingWith: '',
      habits: [],
      medicalHistory: [],
      summary: '',
      ab: [],
      at: [],
      c: [],
      d: [],
      di: [],
      er: [],
      f: [],
      fracture: [],
      m: [],
      mo1: [],
      mo2: [],
      mo3: [],
      rs: [],
      tp: [],
      ex: [],
      r: [],
      s: [],
      pf: [],
      hasFormFilled: false,
      hasDentalHistoryFilled: false,
      hasDentalCheckupDone: false,
      isAdult: false);

  Patient copyWith(
          {String? schoolId,
          String? schoolName,
          int? patientId,
          String? name,
          int? patientPhoneNo,
          DateTime? date,
          int? age,
          String? gender,
          int? height,
          int? weight,
          bool? hasVisitedDentist,
          String? noOfBrushingTimes,
          String? brushingWith,
          List<String>? habits,
          List<String>? medicalHistory,
          String? summary,
          List<int>? ab,
          List<int>? at,
          List<int>? c,
          List<int>? d,
          List<int>? di,
          List<int>? er,
          List<int>? f,
          List<int>? fracture,
          List<int>? m,
          List<int>? mo1,
          List<int>? mo2,
          List<int>? mo3,
          List<int>? rs,
          List<int>? tp,
          List<int>? ex,
          List<int>? r,
          List<int>? s,
          List<int>? pf,
          bool? hasFormFilled,
          bool? hasDentalHistoryFilled,
          bool? hasDentalCheckupDone,
          bool? isAdult}) =>
      Patient(
          schoolId: schoolId ?? this.schoolId,
          schoolName: schoolName ?? this.schoolName,
          patientId: patientId ?? this.patientId,
          name: name ?? this.name,
          patientPhoneNo: patientPhoneNo ?? this.patientPhoneNo,
          date: date ?? this.date,
          age: age ?? this.age,
          gender: gender ?? this.gender,
          height: height ?? this.height,
          weight: weight ?? this.weight,
          hasVisitedDentist: hasVisitedDentist ?? this.hasVisitedDentist,
          noOfBrushingTimes: noOfBrushingTimes ?? this.noOfBrushingTimes,
          brushingWith: brushingWith ?? this.brushingWith,
          habits: habits ?? this.habits,
          medicalHistory: medicalHistory ?? this.medicalHistory,
          summary: summary ?? this.summary,
          ab: ab ?? this.ab,
          at: at ?? this.at,
          c: c ?? this.c,
          d: d ?? this.d,
          di: di ?? this.di,
          er: er ?? this.er,
          f: f ?? this.f,
          fracture: fracture ?? this.fracture,
          m: m ?? this.m,
          mo1: mo1 ?? this.mo1,
          mo2: mo2 ?? this.mo2,
          mo3: mo3 ?? this.mo3,
          rs: rs ?? this.rs,
          tp: tp ?? this.tp,
          ex: ex ?? this.ex,
          r: r ?? this.r,
          s: s ?? this.s,
          pf: pf ?? this.pf,
          hasFormFilled: hasFormFilled ?? this.hasFormFilled,
          hasDentalHistoryFilled:
              hasDentalHistoryFilled ?? this.hasDentalHistoryFilled,
          hasDentalCheckupDone:
              hasDentalCheckupDone ?? this.hasDentalCheckupDone,
          isAdult: isAdult ?? this.isAdult);

  factory Patient.fromJson(String str) => Patient.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Patient.fromMap(Map<String, dynamic> json) => Patient(
      schoolId: json["schoolId"],
      schoolName: json["schoolName"],
      patientId: json["patientId"],
      name: json["name"],
      patientPhoneNo: json["patientPhoneNo"],
      date: DateTime.parse(json["date"]),
      age: json["age"],
      gender: json["gender"],
      height: json["height"],
      weight: json["weight"],
      hasVisitedDentist: json["hasVisitedDentist"],
      noOfBrushingTimes: json["noOfBrushingTimes"],
      brushingWith: json["brushingWith"],
      habits: List<String>.from(json["habits"].map((x) => x)),
      medicalHistory: List<String>.from(json["medicalHistory"].map((x) => x)),
      summary: json["summary"],
      ab: json["AB"] == null ? [] : List<int>.from(json["AB"].map((x) => x)),
      at: json["AT"] == null ? [] : List<int>.from(json["AT"].map((x) => x)),
      c: json["C"] == null ? [] : List<int>.from(json["C"].map((x) => x)),
      d: json["D"] == null ? [] : List<int>.from(json["D"].map((x) => x)),
      di: json["DI"] == null ? [] : List<int>.from(json["DI"].map((x) => x)),
      er: json["ER"] == null ? [] : List<int>.from(json["ER"].map((x) => x)),
      f: json["F"] == null ? [] : List<int>.from(json["F"].map((x) => x)),
      fracture:
          json["#"] == null ? [] : List<int>.from(json["#"].map((x) => x)),
      m: json["M"] == null ? [] : List<int>.from(json["M"].map((x) => x)),
      mo1: json["MO1"] == null ? [] : List<int>.from(json["MO1"].map((x) => x)),
      mo2: json["MO2"] == null ? [] : List<int>.from(json["MO2"].map((x) => x)),
      mo3: json["MO3"] == null ? [] : List<int>.from(json["MO3"].map((x) => x)),
      rs: json["RS"] == null ? [] : List<int>.from(json["RS"].map((x) => x)),
      tp: json["TP"] == null ? [] : List<int>.from(json["TP"].map((x) => x)),
      ex: json["EX"] == null ? [] : List<int>.from(json["EX"].map((x) => x)),
      r: json["R"] == null ? [] : List<int>.from(json["R"].map((x) => x)),
      s: json["S"] == null ? [] : List<int>.from(json["S"].map((x) => x)),
      pf: json["PF"] == null ? [] : List<int>.from(json["PF"].map((x) => x)),
      hasFormFilled: json['hasFormFilled'] ?? false,
      hasDentalHistoryFilled: json['hasDentalHistoryFilled'] ?? false,
      hasDentalCheckupDone: json['hasDentalCheckupDone'] ?? false,
      isAdult: json['isAdult']);

  factory Patient.fromdocument(DocumentSnapshot doc) {
    Map json = doc.data() as Map;
    return Patient(
        schoolId: json["schoolId"] ?? '',
        schoolName: json["schoolName"] ?? '',
        patientId: json["patientId"] ?? '',
        name: json["name"] ?? '',
        patientPhoneNo: json["patientPhoneNo"] ?? 0,
        date: DateTime.parse(json["date"]),
        age: json["age"] ?? 0,
        gender: json["gender"] ?? '',
        height: json["height"] ?? 0,
        weight: json["weight"] ?? 0,
        hasVisitedDentist: json["hasVisitedDentist"],
        noOfBrushingTimes: json["noOfBrushingTimes"],
        brushingWith: json["brushingWith"],
        habits: json["habits"] == null
            ? null
            : List<String>.from(json["habits"].map((x) => x)),
        medicalHistory: json["medicalHistory"] == null
            ? null
            : List<String>.from(json["medicalHistory"].map((x) => x)),
        summary: json["summary"],
        ab: json["AB"] == null ? [] : List<int>.from(json["AB"].map((x) => x)),
        at: json["AT"] == null ? [] : List<int>.from(json["AT"].map((x) => x)),
        c: json["C"] == null ? [] : List<int>.from(json["C"].map((x) => x)),
        d: json["D"] == null ? [] : List<int>.from(json["D"].map((x) => x)),
        di: json["DI"] == null ? [] : List<int>.from(json["DI"].map((x) => x)),
        er: json["ER"] == null ? [] : List<int>.from(json["ER"].map((x) => x)),
        f: json["F"] == null ? [] : List<int>.from(json["F"].map((x) => x)),
        fracture:
            json["#"] == null ? [] : List<int>.from(json["#"].map((x) => x)),
        m: json["M"] == null ? [] : List<int>.from(json["M"].map((x) => x)),
        mo1: json["MO1"] == null
            ? []
            : List<int>.from(json["MO1"].map((x) => x)),
        mo2: json["MO2"] == null
            ? []
            : List<int>.from(json["MO2"].map((x) => x)),
        mo3: json["MO3"] == null
            ? []
            : List<int>.from(json["MO3"].map((x) => x)),
        rs: json["RS"] == null ? [] : List<int>.from(json["RS"].map((x) => x)),
        tp: json["TP"] == null ? [] : List<int>.from(json["TP"].map((x) => x)),
        ex: json["EX"] == null ? [] : List<int>.from(json["EX"].map((x) => x)),
        r: json["R"] == null ? [] : List<int>.from(json["R"].map((x) => x)),
        s: json["S"] == null ? [] : List<int>.from(json["S"].map((x) => x)),
        pf: json["PF"] == null ? [] : List<int>.from(json["PF"].map((x) => x)),
        hasFormFilled: json['hasFormFilled'] ?? false,
        hasDentalHistoryFilled: json['hasDentalHistoryFilled'] ?? false,
        hasDentalCheckupDone: json['hasDentalCheckupDone'] ?? false,
        isAdult: json['isAdult'] ?? false);
  }
  Map<String, dynamic> toMap() => {
        "schoolId": schoolId,
        "schoolName": schoolName,
        "patientId": patientId,
        "name": name,
        "patientPhoneNo": patientPhoneNo,
        "date": date.toIso8601String(),
        "age": age,
        "gender": gender,
        "height": height,
        "weight": weight,
        "hasVisitedDentist": hasVisitedDentist,
        "noOfBrushingTimes": noOfBrushingTimes,
        "brushingWith": brushingWith,
        "habits":
            habits == null ? [] : List<dynamic>.from(habits!.map((x) => x)),
        "medicalHistory": medicalHistory == null
            ? []
            : List<dynamic>.from(medicalHistory!.map((x) => x)),
        "summary": summary,
        "AB": ab == null ? [] : List<dynamic>.from(ab!.map((x) => x)).toList(),
        "AT": at == null ? [] : List<dynamic>.from(at!.map((x) => x)).toList(),
        "C": c == null ? [] : List<dynamic>.from(c!.map((x) => x)).toList(),
        "D": d == null ? [] : List<dynamic>.from(d!.map((x) => x)).toList(),
        "DI": di == null ? [] : List<dynamic>.from(di!.map((x) => x)).toList(),
        "ER": er == null ? [] : List<dynamic>.from(er!.map((x) => x)).toList(),
        "F": f == null ? [] : List<dynamic>.from(f!.map((x) => x)).toList(),
        "#": fracture == null
            ? []
            : List<dynamic>.from(fracture!.map((x) => x)).toList(),
        "M": m == null ? [] : List<dynamic>.from(m!.map((x) => x)).toList(),
        "MO1":
            mo1 == null ? [] : List<dynamic>.from(mo1!.map((x) => x)).toList(),
        "MO2":
            mo2 == null ? [] : List<dynamic>.from(mo2!.map((x) => x)).toList(),
        "MO3":
            mo3 == null ? [] : List<dynamic>.from(mo3!.map((x) => x)).toList(),
        "RS": rs == null ? [] : List<dynamic>.from(rs!.map((x) => x)).toList(),
        "TP": tp == null ? [] : List<dynamic>.from(tp!.map((x) => x)).toList(),
        "EX": ex == null ? [] : List<dynamic>.from(ex!.map((x) => x)).toList(),
        "R": r == null ? [] : List<dynamic>.from(r!.map((x) => x)).toList(),
        "S": s == null ? [] : List<dynamic>.from(s!.map((x) => x)).toList(),
        "PF": pf == null ? [] : List<dynamic>.from(pf!.map((x) => x)).toList(),
        " hasFormFilled": hasFormFilled,
        "hasDentalHistoryFilled": hasDentalHistoryFilled,
        "hasDentalCheckupDone": hasDentalCheckupDone,
        "isAdult": isAdult
      };
  @override
  String toString() {
    return 'Patient('
        'schoolId: $schoolId, '
        'schoolName: $schoolName, '
        'patientId: $patientId, '
        'name: $name, '
        'patientPhoneNo: $patientPhoneNo, '
        'date: $date, '
        'age: $age, '
        'gender: $gender, '
        'height: $height, '
        'weight: $weight, '
        'hasVisitedDentist: $hasVisitedDentist, '
        'noOfBrushingTimes: $noOfBrushingTimes, '
        'brushingWith: $brushingWith, '
        'habits: $habits, '
        'medicalHistory: $medicalHistory, '
        'summary: $summary, '
        'ab: $ab, '
        'at: $at, '
        'c: $c, '
        'd: $d, '
        'di: $di, '
        'er: $er, '
        'f: $f, '
        'fracture: $fracture, '
        'm: $m, '
        'mo1: $mo1, '
        'mo2: $mo2, '
        'mo3: $mo3, '
        'rs: $rs, '
        'tp: $tp, '
        'ex: $ex, '
        'r: $r, '
        's: $s, '
        'pf: $pf, '
        'hasFormFilled: $hasFormFilled, '
        'hasDentalHistoryFilled: $hasDentalHistoryFilled, '
        'hasDentalCheckupDone: $hasDentalCheckupDone, '
        'isAdult: $isAdult'
        ')';
  }
}
