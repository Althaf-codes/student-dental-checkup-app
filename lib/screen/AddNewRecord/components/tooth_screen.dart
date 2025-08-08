// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/add_patient_dental_checkup1_adult_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/dental_detail_screen.dart';

class ToothScreen extends StatefulWidget {
  final bool hasDone;
  final bool isChild;

  // final Patient patient;
  const ToothScreen({
    Key? key,
    required this.hasDone,
    required this.isChild,
    // required this.patient,
  }) : super(key: key);

  @override
  State<ToothScreen> createState() => _ToothScreenState();
}

class _ToothScreenState extends State<ToothScreen> {
  // Map<int, List<String>> childTestTeethData = {
  //   55: ['AB'],
  //   54: ['AT'],
  //   53: ['C'],
  //   52: [],
  //   51: [],
  //   61: ['R'],
  //   62: ['R'],
  //   63: [],
  //   64: [],
  //   65: ['C', 'mo1', 'EX'],
  //   85: ['mo1', 'EX'],
  //   84: [],
  //   83: ['R'],
  //   82: ['D'],
  //   81: [],
  //   71: [],
  //   72: ['R'],
  //   73: [],
  //   74: ['D'],
  //   75: []
  // };

  // Map<int, List<String>> adultTestTeethData = {
  //   18: ['AB'],
  //   17: ['AT'],
  //   16: ['C'],
  //   15: [],
  //   14: [],
  //   13: ['R'],
  //   12: ['R'],
  //   11: [],
  //   21: [],
  //   22: ['C', 'Mo1', 'EX'],
  //   23: ['Mo1', 'EX'],
  //   24: [],
  //   25: ['R'],
  //   26: ['D'],
  //   27: [],
  //   28: [],
  //   48: ['R'],
  //   47: [],
  //   46: ['D'],
  //   45: [],
  //   44: ['AB'],
  //   43: ['AT'],
  //   42: ['C'],
  //   41: [],
  //   31: [],
  //   32: ['R'],
  //   33: ['R'],
  //   34: [],
  //   35: [],
  //   36: ['AB'],
  //   37: ['AT'],
  //   38: ['C'],
  // };

  Map<int, List<String>> childmap = {
    55: [],
    54: [],
    53: [],
    52: [],
    51: [],
    61: [],
    62: [],
    63: [],
    64: [],
    65: [],
    85: [],
    84: [],
    83: [],
    82: [],
    81: [],
    71: [],
    72: [],
    73: [],
    74: [],
    75: [],
  };
  Map<int, List<String>> adultmap = {
    11: [],
    12: [],
    13: [],
    14: [],
    15: [],
    16: [],
    17: [],
    18: [],
    21: [],
    22: [],
    23: [],
    24: [],
    25: [],
    26: [],
    27: [],
    28: [],
    48: [],
    47: [],
    46: [],
    45: [],
    44: [],
    43: [],
    42: [],
    41: [],
    31: [],
    32: [],
    33: [],
    34: [],
    35: [],
    36: [],
    37: [],
    38: [],
  };

  Map<int, List<String>> convertChildIntArrToMap(
      {required List<int> arr, required String problemCode}) {
    Map<int, List<String>> innerChildmap = {
      55: [],
      54: [],
      53: [],
      52: [],
      51: [],
      61: [],
      62: [],
      63: [],
      64: [],
      65: [],
      85: [],
      84: [],
      83: [],
      82: [],
      81: [],
      71: [],
      72: [],
      73: [],
      74: [],
      75: [],
    };

    for (var element in arr) {
      if (innerChildmap.containsKey(element)) {
        innerChildmap[element]!.add(problemCode);
      } else {
        innerChildmap[element] = [problemCode];
      }
    }
    return innerChildmap;
  }

  Map<int, List<String>> convertAdultIntArrToMap(
      {required List<int> arr, required String problemCode}) {
    Map<int, List<String>> innerAdultmap = {
      11: [],
      12: [],
      13: [],
      14: [],
      15: [],
      16: [],
      17: [],
      18: [],
      21: [],
      22: [],
      23: [],
      24: [],
      25: [],
      26: [],
      27: [],
      28: [],
      48: [],
      47: [],
      46: [],
      45: [],
      44: [],
      43: [],
      42: [],
      41: [],
      31: [],
      32: [],
      33: [],
      34: [],
      35: [],
      36: [],
      37: [],
      38: [],
    };

    for (var element in arr) {
      if (innerAdultmap.containsKey(element)) {
        innerAdultmap[element]!.add(problemCode);
      } else {
        innerAdultmap[element] = [problemCode];
      }
    }
    return innerAdultmap;
  }

  void loadChildValues({required Patient patient}) {
    Map<String, List<int>> problemMap = {
      'AB': patient.ab!,
      'AT': patient.at!,
      'C': patient.c!,
      'D': patient.di!,
      'DI': patient.di!,
      'ER': patient.er!,
      'F': patient.f!,
      '#': patient.fracture!,
      'M': patient.m!,
      'MO1': patient.mo1!,
      'MO2': patient.mo2!,
      'MO3': patient.mo3!,
      'RS': patient.rs!,
      'TP': patient.tp!,
      'EX': patient.ex!,
      'R': patient.r!,
      'S': patient.s!,
      'PF': patient.pf!,
    };

    Map<int, List<String>> innerChildmap = {
      55: [],
      54: [],
      53: [],
      52: [],
      51: [],
      61: [],
      62: [],
      63: [],
      64: [],
      65: [],
      85: [],
      84: [],
      83: [],
      82: [],
      81: [],
      71: [],
      72: [],
      73: [],
      74: [],
      75: [],
    };

    problemMap.forEach((name, arr) {
      // convertChildIntArrToMap(arr: arr, problemCode: name);
      for (var element in arr) {
        if (innerChildmap.containsKey(element)) {
          innerChildmap[element]!.add(name);
        } else {
          innerChildmap[element] = [name];
        }
      }
    });
    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        setState(() {
          childmap = innerChildmap;
          isloaded = true;
        });
      },
    );
  }

  void loadAdultValues({required Patient patient}) {
    Map<String, List<int>> problemMap = {
      'AB': patient.ab!,
      'AT': patient.at!,
      'C': patient.c!,
      'D': patient.d!,
      'DI': patient.di!,
      'ER': patient.er!,
      'F': patient.f!,
      '#': patient.fracture!,
      'M': patient.m!,
      'MO1': patient.mo1!,
      'MO2': patient.mo2!,
      'MO3': patient.mo3!,
      'RS': patient.rs!,
      'TP': patient.tp!,
      'EX': patient.ex!,
      'R': patient.r!,
      'S': patient.s!,
      'PF': patient.pf!,
    };

    Map<int, List<String>> innerAdultmap = {
      11: [],
      12: [],
      13: [],
      14: [],
      15: [],
      16: [],
      17: [],
      18: [],
      21: [],
      22: [],
      23: [],
      24: [],
      25: [],
      26: [],
      27: [],
      28: [],
      48: [],
      47: [],
      46: [],
      45: [],
      44: [],
      43: [],
      42: [],
      41: [],
      31: [],
      32: [],
      33: [],
      34: [],
      35: [],
      36: [],
      37: [],
      38: [],
    };

    problemMap.forEach((name, arr) {
      // convertAdultIntArrToMap(arr: arr, problemCode: name);
      for (var element in arr) {
        if (innerAdultmap.containsKey(element)) {
          innerAdultmap[element]!.add(name);
        } else {
          innerAdultmap[element] = [name];
        }
      }
    });

    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        setState(() {
          adultmap = innerAdultmap;
          isloaded = true;
        });
      },
    );
  }

  late ScrollController _scrollController;
  late Patient patient;
  bool isloaded = false;
  @override
  void initState() {
    _scrollController = ScrollController();
    print("init state is called");
    patient =
        Provider.of<DoctorProvider>(context, listen: false).searchedPatient!;

    // widget.patient.isAdult!
    //     ? loadAdultValues(patient: widget.patient)
    //     : loadChildValues(patient: widget.patient);
    print("THE PATIENT IS: ${patient.toString()}");
    patient.isAdult!
        ? loadAdultValues(patient: patient)
        : loadChildValues(patient: patient);
    // _loadWidgetAfterDelay;
    super.initState();
  }

  // void _loadWidgetAfterDelay() {
  //   Future.delayed(Duration(seconds: 5), () {
  //     setState(() {
  //       isloaded = true;
  //     });
  //   });
  // }

  @override
  void didChangeDependencies() {
    print("didChangeDependenices called");
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print("the widget values are ${widget.hasDone} and ${widget.isChild} ");
    return Scaffold(
        appBar: AppBar(
          leading: BackButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          actions: [
            // Consumer<DoctorProvider>(builder: (context, value, child) {
            //   // print(value.searchedPatient.toString());
            //   if (value.searchedPatient == null) {
            //     return const CircularProgressIndicator();
            //   }
            //   Patient patient = value.searchedPatient!;
            //   // patient.isAdult!
            //   //     ? loadAdultValues(patient: patient)
            //   //     : loadChildValues(patient: patient);
            //   return

            GestureDetector(
              onTap: () async {
                await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            AddPatientCentalCheckup1AdultScreen(
                              asset: widget.isChild == true
                                  ? 'assets/teeth_children.svg'
                                  : 'assets/teeth_adult.svg',
                              problems: widget.isChild ? childmap : adultmap,
                              isAdult: patient.isAdult!,
                              patient: patient,
                            ))).then((val) {
                  print("Navigator Got POPPED");
                  setState(() {
                    patient = val as Patient;
                  });
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 20,
                  width: 20,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: GlobalVariables.lightBlueColor),
                  child: const Icon(
                    Icons.edit,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            )
            // })
          ],
          backgroundColor: GlobalVariables.lightBlueColor,
          title: const Text(
            'Dental Detail',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ),
        body:
            // Consumer<DoctorProvider>(builder: (context, value, child) {
            //   // print(value.searchedPatient.toString());
            //   if (value.searchedPatient == null) {
            //     return const CircularProgressIndicator();
            //   }
            //   Patient patient = value.searchedPatient!;
            //   patient.isAdult!
            //       ? loadAdultValues(patient: patient)
            //       : loadChildValues(patient: patient);
            //   return
            SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              isloaded
                  ? DentalDetailScreen(
                      asset: widget.isChild
                          ? 'assets/teeth_children.svg'
                          : 'assets/teeth_adult.svg', //'assets/teeth_adult.svg',
                      diseases: widget.isChild ? childmap : adultmap,
                      isAdult: !widget.isChild,
                    )
                  : const Center(child: CircularProgressIndicator.adaptive()),
              Text(
                'Status : ${patient.hasDentalCheckupDone ? 'DONE' : 'PENDING'}',
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
              widget.isChild
                  ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Table(
                        border: TableBorder.all(),
                        children: [
                          TableRow(children: [
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Tooth Number',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Problems',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Status',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ]),
                          ...childmap.entries.map((ele) {
                            final id = ele.key;
                            final toothProblems = ele.value;
                            Color color;
                            switch (toothProblems.length) {
                              case 0:
                                color = Colors.green;
                                break;
                              case 1:
                                color = Colors.yellow;
                                break;
                              case 2:
                                color = Colors.orange;
                                break;
                              default:
                                color = Colors.red;
                                break;
                            }
                            return buildRow(
                                toothNumber: id,
                                problems: toothProblems,
                                color: color);
                          }).toList(),
                        ],
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Table(
                        border: TableBorder.all(),
                        children: [
                          TableRow(children: [
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Tooth Number',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Problems',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            Center(
                              child: Container(
                                height: 30,
                                padding: const EdgeInsets.all(4),
                                alignment: Alignment.center,
                                color: GlobalVariables.lightBlueColor,
                                child: const Text(
                                  'Status',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ]),
                          ...adultmap.entries.map((ele) {
                            final id = ele.key;
                            final toothProblems = ele.value;
                            Color color;
                            switch (toothProblems.length) {
                              case 0:
                                color = Colors.green;
                                break;
                              case 1:
                                color = Colors.yellow;
                                break;
                              case 2:
                                color = Colors.orange;
                                break;
                              default:
                                color = Colors.red;
                                break;
                            }
                            return buildRow(
                                toothNumber: id,
                                problems: toothProblems,
                                color: color);
                          }).toList()
                        ],
                      ),
                    )
            ],
          ),
        ));
    // }));
  }

  TableRow buildRow(
      {required int toothNumber,
      required List<String> problems,
      required Color color}) {
    return TableRow(children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Text(
            '$toothNumber',
            style: const TextStyle(
                color: Colors.black, fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      TableCell(
        child: showDiseases(problems: problems),
      ),
      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Align(
          alignment: Alignment.center,
          child: Container(
            height: 20,
            width: 20,
            // alignment: Alignment.center,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(color: Colors.black)),
          ),
        ),
      )
    ]);
  }

  Widget showDiseases({required List<String> problems}) {
    return Wrap(
      children: [
        ...problems.map((disease) {
          return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(3)),
                  child: Text(
                    disease,
                    style: const TextStyle(
                        color: GlobalVariables.lightBlueColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  )));
        }).toList()
      ],
    );
  }
}


//---------------------------------PREVIOUS SCREEN WITH SCAFFOLD-----------------------------------------------
//  Scaffold(
//         appBar: AppBar(
//           leading: BackButton(
//             color: Colors.white,
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//           actions: [
//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) =>
//                             AddPatientDentalCheckupDetails2AdultScreen()));
//               },
//               child: Container(
//                 height: 20,
//                 width: 20,
//                 decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: GlobalVariables.lightBlueColor),
//                 child: const Icon(
//                   Icons.edit,
//                   size: 20,
//                   color: Colors.white,
//                 ),
//               ),
//             )
//           ],
//           backgroundColor: GlobalVariables.lightBlueColor,
//           title: const Text(
//             'Dental Detail',
//             style: TextStyle(
//                 color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14),
//           ),
//         ),
//         body: SingleChildScrollView(
//           physics: NeverScrollableScrollPhysics(),
//           controller: _scrollController,
//           child: Column(
//             children: [
//               DentalDetailScreen(
//                 asset: 'assets/teeth_adult.svg', //'assets/teeth_adult.svg',
//                 diseases: adultTeethData, isAdult: true,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Table(
//                   border: TableBorder.all(),
//                   children: [
//                     TableRow(children: [
//                       Center(
//                         child: Container(
//                           height: 30,
//                           padding: const EdgeInsets.all(4),
//                           alignment: Alignment.center,
//                           color: GlobalVariables.lightBlueColor,
//                           child: const Text(
//                             'Tooth Number',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ),
//                       Center(
//                         child: Container(
//                           height: 30,
//                           padding: const EdgeInsets.all(4),
//                           alignment: Alignment.center,
//                           color: GlobalVariables.lightBlueColor,
//                           child: const Text(
//                             'Problems',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ),
//                       Center(
//                         child: Container(
//                           height: 30,
//                           padding: const EdgeInsets.all(4),
//                           alignment: Alignment.center,
//                           color: GlobalVariables.lightBlueColor,
//                           child: const Text(
//                             'Status',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ),
//                     ]),
//                     ...adultTeethData.entries.map((ele) {
//                       final id = ele.key;
//                       final toothProblems = ele.value;
//                       Color color;
//                       switch (toothProblems.length) {
//                         case 0:
//                           color = Colors.green;
//                           break;
//                         case 1:
//                           color = Colors.yellow;
//                           break;
//                         case 2:
//                           color = Colors.orange;
//                           break;
//                         default:
//                           color = Colors.red;
//                           break;
//                       }
//                       return buildRow(
//                           toothNumber: id,
//                           problems: toothProblems,
//                           color: color);
//                     }).toList()
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ));
//   }


// String adultIdToString(int id) {
//   final (up, left, number) = switch (id) {
//     < 8 => (true, false, 8 - id),
//     < 16 => (true, true, id - 8 + 1),
//     < 24 => (false, true, 24 - id),
//     _ => (false, false, id - 24 + 1),
//   };
//   return '${up? 'up' : 'down'} ${left? 'left' : 'right'} #$number';
// }
