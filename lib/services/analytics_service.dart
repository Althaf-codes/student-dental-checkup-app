import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:student_dental_record_app/model/analytics_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';

class AnalyticsService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<School>> getSchoolStudentCounts() async {
    QuerySnapshot snapshot = await _db.collection('schools').get();

    List<School> allSchools =
        snapshot.docs.map((doc) => School.fromDocument(doc)).toList();

    return allSchools;
  }

  Future<List<StudentAgeData>> getAgesWithProblems(
      {required String problemCode}) async {
    var snapshot = await _db
        .collection('patients')
        .where(problemCode, isNotEqualTo: []).get();
    Map<int, int> ageCounts = {};

    for (var doc in snapshot.docs) {
      int age = doc['age'];
      if (ageCounts.containsKey(age)) {
        ageCounts[age] = ageCounts[age]! + 1;
      } else {
        ageCounts[age] = 1;
      }
    }

    return ageCounts.entries
        .map((e) => StudentAgeData(age: e.key, count: e.value)) // snapshot.docs
        // .lengththis is count of patient with such problem. If "count: e.value" -> this will be the no of teeth affected with such problems
        .toList()
        .reversed
        .toList();
  }

  // Future<List<StudentAgeData>> getAgesWithDecay() async {
  //   var snapshot =
  //       await _db.collection('patients').where('d', isNotEqualTo: []).get();
  //   Map<int, int> ageCounts = {};

  //   for (var doc in snapshot.docs) {
  //     int age = doc['age'];
  //     if (ageCounts.containsKey(age)) {
  //       ageCounts[age] = ageCounts[age]! + 1;
  //     } else {
  //       ageCounts[age] = 1;
  //     }
  //   }

  //   return ageCounts.entries
  //       .map((e) => StudentAgeData(age: e.key, count: e.value))
  //       .toList();
  // }

  Future<List<AgeProblemData>> getProblemsForAge(int age) async {
    var snapshot =
        await _db.collection('patients').where('age', isEqualTo: age).get();
    Map<String, int> problemCounts = {};

    for (var doc in snapshot.docs) {
      List<String> problemFields = [
        'AB',
        'AT',
        'C',
        'D',
        'DI',
        'ER',
        'F',
        '#',
        'M',
        'MO1',
        'MO2',
        'MO3',
        'RS',
        'TP',
        'EX',
        'R',
        'S',
        'PF'
      ];

      for (var field in problemFields) {
        if (doc[field] != null && doc[field].length > 0) {
          if (problemCounts.containsKey(field)) {
            problemCounts[field] = problemCounts[field]! + 1;
          } else {
            problemCounts[field] = 1;
          }
        }
      }
    }

    return problemCounts.entries
        .map((e) => AgeProblemData(problem: e.key, count: e.value))
        .toList();
  }
}
