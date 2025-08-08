import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/services/doctor_service.dart';
import 'package:student_dental_record_app/widgets/choicechip_widget.dart';

class AddPatientDentalCheckupDetails2AdultScreen extends StatefulWidget {
  const AddPatientDentalCheckupDetails2AdultScreen({super.key});

  @override
  State<AddPatientDentalCheckupDetails2AdultScreen> createState() =>
      _AddPatientDentalCheckupDetails2AdultScreenState();
}

class _AddPatientDentalCheckupDetails2AdultScreenState
    extends State<AddPatientDentalCheckupDetails2AdultScreen> {
  // final List<int> _abrasion = [];
  // final List<int> _attrition = [];
  // final List<int> _crown = [];
  // final List<int> _decayed = [];
  // final List<int> _discoloured = [];
  // final List<int> _erosion = [];
  // final List<int> _filled = [];
  // final List<int> _fracture = [];
  // final List<int> _missing = [];
  // final List<int> _mo1 = [];
  // final List<int> _mo2 = [];
  // final List<int> _mo3 = [];
  // final List<int> _rootStump = [];
  // final List<int> _percusionPain = [];
  // final List<int> _extraction = [];
  // final List<int> _scaling = [];
  // final List<int> _pitAndFissureSealant = [];
  // final List<int> _restoration = [];

  // final List<List<int>> mobility = [];

// ----------------------------------------------
  // final List<int> _abrasion = [55];
  // final List<int> _attrition = [54];
  // final List<int> _crown = [53, 65];
  // final List<int> _decayed = [82, 74];
  // final List<int> _discoloured = [];
  // final List<int> _erosion = [];
  // final List<int> _filled = [];
  // final List<int> _fracture = [];
  // final List<int> _missing = [];
  // final List<int> _mo1 = [65, 85];
  // final List<int> _mo2 = [];
  // final List<int> _mo3 = [];
  // final List<int> _rootStump = [];
  // final List<int> _percusionPain = [];
  // final List<int> _extraction = [65, 85];
  // final List<int> _scaling = [];
  // final List<int> _pitAndFissureSealant = [];
  // final List<int> _restoration = [61, 62, 72, 83];
// ----------------------------------------------

// ----------------------------------------------
  // Map<int, List<String>> childmap = {
  //   55: [],
  //   54: [],
  //   53: [],
  //   52: [],
  //   51: [],
  //   61: [],
  //   62: [],
  //   63: [],
  //   64: [],
  //   65: [],
  //   85: [],
  //   84: [],
  //   83: [],
  //   82: [],
  //   81: [],
  //   71: [],
  //   72: [],
  //   73: [],
  //   74: [],
  //   75: [],
  // };
// ----------------------------------------------

// ----------------------------------------------

  // Map<int, List<String>> adultmap1 = {
  //   11: [],
  //   12: [],
  //   13: [],
  //   14: [],
  //   15: [],
  //   16: [],
  //   17: [],
  //   18: [],
  //   21: [],
  //   22: [],
  //   23: [],
  //   24: [],
  //   25: [],
  //   26: [],
  //   27: [],
  //   28: [],
  //   48: [],
  //   47: [],
  //   46: [],
  //   45: [],
  //   44: [],
  //   43: [],
  //   42: [],
  //   41: [],
  //   31: [],
  //   32: [],
  //   33: [],
  //   34: [],
  //   35: [],
  //   36: [],
  //   37: [],
  //   38: [],
  // };
// ----------------------------------------------

//       required List<int> abrasion,
//       required List<int> attrition,
//       required List<int> crown,
//       required List<int> decayed,
//       required List<int> discoured,
//       required List<int> erosion,
//       required List<int> filled,
//       required List<int> fracture,
//       required List<int> missing,
//       required List<int> mo1,
//       required List<int> mo2,
//       required List<int> mo3,
//       required List<int> rootStump,
//       required List<int> percusionPain,
//       required List<int> extraction,
//       required List<int> restoration,
//       required List<int> scaling,
//       required List<int> pitAndFissureSealant

  // void convertAllArraysToMap({
  //   required List<List<int>> allProblemsArr,
  // }) {
  //   for
  // }

// ----------------------------------------------

  // void convertIntArrToMap(
  //     {required List<int> arr, required String problemCode}) {
  //   for (var element in arr) {
  //     if (childmap.containsKey(element)) {
  //       childmap[element]!.add(problemCode);
  //     } else {
  //       childmap[element] = [problemCode];
  //     }
  //   }
  // }
// ----------------------------------------------

///////////////////////////////////////////////////////////

  // List<String> _problems = [
  //   'abrasion',
  //   'attirition',
  //   'crown',
  //   'decayed',
  //   'discoloured',
  //   'erosion',
  //   'filled',
  //   'fracture',
  //   'missing',
  //   'mo1',
  //   'mo2',
  //   'mo3',
  //   'rootStump',
  //   'percusionPain',
  //   'extraction',
  //   'restoration',
  //   'scaling',
  //   'pitAndFissureSealant'
  // ];

// ----------------------------------------------

  // final List<String> c55 = [];
  // final List<String> c54 = [];
  // final List<String> c53 = [];
  // final List<String> c52 = [];
  // final List<String> c51 = [];
  // final List<String> c61 = [];
  // final List<String> c62 = [];
  // final List<String> c63 = [];
  // final List<String> c64 = [];
  // final List<String> c65 = [];
  // final List<String> c85 = [];
  // final List<String> c84 = [];
  // final List<String> c83 = [];
  // final List<String> c82 = [];
  // final List<String> c81 = [];
  // final List<String> c71 = [];
  // final List<String> c72 = [];
  // final List<String> c73 = [];
  // final List<String> c74 = [];
  // final List<String> c75 = [];
// ----------------------------------------------

// ----------------------------------------------

  // Map<String, List<int>> childmap2 = {
  //   'AB': [],
  //   'AT': [],
  //   'C': [],
  //   'D': [],
  //   'DI': [],
  //   'ER': [],
  //   'F': [],
  //   '#': [],
  //   'M': [],
  //   'mo1': [],
  //   'mo2': [],
  //   'mo3': [],
  //   'RS': [],
  //   'TP': [],
  //   'EX': [],
  //   'R': [],
  //   'S': [],
  //   'PF': [],
  // };

  // void convertStringArrtoMap(
  //     {required List<String> arr, required int problemToothNumber}) {
  //   for (var element in arr) {
  //     if (childmap2.containsKey(element)) {
  //       childmap2[element]!.add(problemToothNumber);
  //     } else {
  //       childmap2[element] = [problemToothNumber];
  //     }
  //   }
  // }
// ----------------------------------------------

// ////////////////////////////////////////////////////////

// ----------------------------------------------

  // List<String> problemCode = [
  //   'AB',
  //   'AT',
  //   'C',
  //   'D',
  //   'DI',
  //   'ER',
  //   'F',
  //   '#',
  //   'M',
  //   'mo1',
  //   'mo2',
  //   'mo3',
  //   'RS',
  //   'TP',
  //   'EX',
  //   'R',
  //   'S',
  //   'PF'
  // ];
// ----------------------------------------------

  List<int> upperLeftTeeth = [18, 17, 16, 15, 14, 13, 12, 11];
  List<int> upperRightTeeth = [21, 22, 23, 24, 25, 26, 27, 28];
  List<int> lowerLeftTeeth = [48, 47, 46, 45, 44, 43, 42, 41];
  List<int> lowerRightTeeth = [31, 32, 33, 45, 35, 36, 37, 38];

  Map<int, List<String>> adultUpperLeftTeethMap = {
    18: [],
    17: [],
    16: [],
    15: [],
    14: [],
    13: [],
    12: [],
    11: [],
  };
  Map<int, List<String>> adultUpperRightTeethMap = {
    21: [],
    22: [],
    23: [],
    24: [],
    25: [],
    26: [],
    27: [],
    28: [],
  };

  Map<int, List<String>> adultLowerLeftTeethMap = {
    48: [],
    47: [],
    46: [],
    45: [],
    44: [],
    43: [],
    42: [],
    41: [],
  };
  Map<int, List<String>> adultLowerRightTeethMap = {
    31: [],
    32: [],
    33: [],
    34: [],
    35: [],
    36: [],
    37: [],
    38: [],
  };

  Map<int, List<String>> childUpperLeftTeethMap = {
    55: [],
    54: [],
    53: [],
    52: [],
    51: [],
  };

  Map<int, List<String>> childUpperRightTeethMap = {
    61: [],
    62: [],
    63: [],
    64: [],
    65: [],
  };

  Map<int, List<String>> childLowerLeftTeethMap = {
    85: [],
    84: [],
    83: [],
    82: [],
    81: [],
  };
  Map<int, List<String>> childLowerRightTeethMap = {
    71: [],
    72: [],
    73: [],
    74: [],
    75: [],
  };
  List<String> problemCode = [
    'AB',
    'AT',
    'C',
    'D',
    'DI',
    'ER',
    'F',
    '#',
    'M',
    'mo1',
    'mo2',
    'mo3',
    'RS',
    'TP',
    'EX',
    'R',
    'S',
    'PF'
  ];
  late ScrollController _scrollController;
  late ScrollController _gridController;

  @override
  void initState() {
    _scrollController = ScrollController();
    _gridController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _gridController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(builder: (context, orientation) {
      return SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                orientation == Orientation.landscape
                    ? const SizedBox(
                        height: 80,
                      )
                    : const SizedBox.shrink(),
                orientation == Orientation.landscape
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ...adultUpperLeftTeethMap.entries.map((ele) {
                            final index = ele.key;
                            final value = ele.value;
                            Color color;
                            switch (value.length) {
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
                            return GestureDetector(
                              onTap: () {
                                // adultUpperLeftTeethMap[index]!.add('test');
                                // setState(() {});
                                showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(
                                        builder: (stfContext, stfSetState) {
                                      return AlertDialog(
                                        insetPadding: EdgeInsets.symmetric(
                                            horizontal: 40, vertical: 20),
                                        clipBehavior:
                                            Clip.antiAliasWithSaveLayer,
                                        title: Text('Tooth ${index} Problems'),
                                        content: customChoiceChip(
                                            title: 'Enter Problems ',
                                            arr: problemCode,
                                            selectedArr:
                                                adultUpperLeftTeethMap[index]!,
                                            ontap: (String selectedField) {
                                              if (!adultUpperLeftTeethMap[
                                                      index]!
                                                  .contains(selectedField)) {
                                                if (adultUpperLeftTeethMap[
                                                            index]!
                                                        .length <
                                                    adultUpperLeftTeethMap[
                                                                index]!
                                                            .length +
                                                        1) {
                                                  adultUpperLeftTeethMap[index]!
                                                      .add(selectedField);
                                                  stfSetState(() {});
                                                  print(adultUpperLeftTeethMap[
                                                      index]);
                                                }
                                              } else {
                                                adultUpperLeftTeethMap[index]!
                                                    .removeWhere((element) =>
                                                        element ==
                                                        selectedField);
                                                stfSetState(() {});
                                                print(adultUpperLeftTeethMap[
                                                    index]);
                                              }
                                            }),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              setState(() {
                                                // tooth.selected = false;
                                              });
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Close'),
                                          ),
                                        ],
                                      );
                                    });
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0, vertical: 10),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: color,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$index',
                                      style: const TextStyle(
                                          decoration: TextDecoration.none,
                                          color: Colors.white,
                                          fontSize: 12),
                                      // textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                          orientation == Orientation.landscape
                              ? const SizedBox(
                                  height: 35,
                                  child: VerticalDivider(
                                    color: Colors.black,
                                    thickness: 2,
                                  ))
                              : const SizedBox.shrink(),
                          ...adultUpperRightTeethMap.entries.map((ele) {
                            final index = ele.key;
                            final value = ele.value;
                            Color color;
                            switch (value.length) {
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
                            return GestureDetector(
                              onTap: () {
                                showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return StatefulBuilder(
                                          builder: (stfContext, stfSetState) {
                                        return AlertDialog(
                                            insetPadding: EdgeInsets.symmetric(
                                                horizontal: 40, vertical: 20),
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            title:
                                                Text('Tooth ${index} Problems'),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    // tooth.selected = false;
                                                  });
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Close'),
                                              ),
                                            ],
                                            content: customChoiceChip(
                                                title: 'Enter Problems ',
                                                arr: problemCode,
                                                selectedArr:
                                                    adultUpperRightTeethMap[
                                                        index]!,
                                                ontap: (String selectedField) {
                                                  if (!adultUpperRightTeethMap[
                                                          index]!
                                                      .contains(
                                                          selectedField)) {
                                                    if (adultUpperRightTeethMap[
                                                                index]!
                                                            .length <
                                                        adultUpperRightTeethMap[
                                                                    index]!
                                                                .length +
                                                            1) {
                                                      adultUpperRightTeethMap[
                                                              index]!
                                                          .add(selectedField);
                                                      stfSetState(() {});
                                                      print(
                                                          adultUpperRightTeethMap[
                                                              index]);
                                                    }
                                                  } else {
                                                    adultUpperRightTeethMap[
                                                            index]!
                                                        .removeWhere(
                                                            (element) =>
                                                                element ==
                                                                selectedField);
                                                    stfSetState(() {});
                                                    print(
                                                        adultUpperRightTeethMap[
                                                            index]);
                                                  }
                                                }));
                                      });
                                    });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0, vertical: 10),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: color,
                                    // borderRadius:
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$index',
                                      style: const TextStyle(
                                          decoration: TextDecoration.none,
                                          color: Colors.white,
                                          fontSize: 12),
                                      // textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      )
                    : const SizedBox.shrink(),

                orientation == Orientation.landscape
                    ? const Divider(
                        color: Colors.black,
                        thickness: 2,
                      )
                    : const SizedBox.shrink(),
                orientation == Orientation.landscape
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ...adultLowerLeftTeethMap.entries.map((ele) {
                            final index = ele.key;
                            final value = ele.value;
                            Color color;
                            switch (value.length) {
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
                            return GestureDetector(
                              onTap: () {
                                // adultUpperLeftTeethMap[index]!.add('test');
                                // setState(() {});
                                showDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(
                                        builder: (stfContext, stfSetState) {
                                      return AlertDialog(
                                        insetPadding: EdgeInsets.symmetric(
                                            horizontal: 40, vertical: 20),
                                        clipBehavior:
                                            Clip.antiAliasWithSaveLayer,
                                        title: Text('Tooth ${index} Problems'),
                                        content: customChoiceChip(
                                            title: 'Enter Problems ',
                                            arr: problemCode,
                                            selectedArr:
                                                adultLowerLeftTeethMap[index]!,
                                            ontap: (String selectedField) {
                                              if (!adultLowerLeftTeethMap[
                                                      index]!
                                                  .contains(selectedField)) {
                                                if (adultLowerLeftTeethMap[
                                                            index]!
                                                        .length <
                                                    adultLowerLeftTeethMap[
                                                                index]!
                                                            .length +
                                                        1) {
                                                  adultLowerLeftTeethMap[index]!
                                                      .add(selectedField);
                                                  stfSetState(() {});
                                                  print(adultLowerLeftTeethMap[
                                                      index]);
                                                }
                                              } else {
                                                adultLowerLeftTeethMap[index]!
                                                    .removeWhere((element) =>
                                                        element ==
                                                        selectedField);
                                                stfSetState(() {});
                                                print(adultLowerLeftTeethMap[
                                                    index]);
                                              }
                                            }),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              setState(() {
                                                // tooth.selected = false;
                                              });
                                              Navigator.of(context).pop();
                                            },
                                            child: Text('Close'),
                                          ),
                                        ],
                                      );
                                    });
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0, vertical: 10),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: color,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$index',
                                      style: const TextStyle(
                                          decoration: TextDecoration.none,
                                          color: Colors.white,
                                          fontSize: 12),
                                      // textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                          orientation == Orientation.landscape
                              ? const SizedBox(
                                  height: 35,
                                  child: VerticalDivider(
                                    color: Colors.black,
                                    thickness: 2,
                                  ))
                              : const SizedBox.shrink(),
                          ...adultLowerRightTeethMap.entries.map((ele) {
                            final index = ele.key;
                            final value = ele.value;
                            Color color;
                            switch (value.length) {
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
                            return GestureDetector(
                              onTap: () {
                                showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context) {
                                      return StatefulBuilder(
                                          builder: (stfContext, stfSetState) {
                                        return AlertDialog(
                                            insetPadding: EdgeInsets.symmetric(
                                                horizontal: 40, vertical: 20),
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            title:
                                                Text('Tooth ${index} Problems'),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    // tooth.selected = false;
                                                  });
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Close'),
                                              ),
                                            ],
                                            content: customChoiceChip(
                                                title: 'Enter Problems ',
                                                arr: problemCode,
                                                selectedArr:
                                                    adultLowerRightTeethMap[
                                                        index]!,
                                                ontap: (String selectedField) {
                                                  if (!adultLowerRightTeethMap[
                                                          index]!
                                                      .contains(
                                                          selectedField)) {
                                                    if (adultLowerRightTeethMap[
                                                                index]!
                                                            .length <
                                                        adultLowerRightTeethMap[
                                                                    index]!
                                                                .length +
                                                            1) {
                                                      adultLowerRightTeethMap[
                                                              index]!
                                                          .add(selectedField);
                                                      stfSetState(() {});
                                                      print(
                                                          adultLowerRightTeethMap[
                                                              index]);
                                                    }
                                                  } else {
                                                    adultLowerRightTeethMap[
                                                            index]!
                                                        .removeWhere(
                                                            (element) =>
                                                                element ==
                                                                selectedField);
                                                    stfSetState(() {});
                                                    print(
                                                        adultLowerRightTeethMap[
                                                            index]);
                                                  }
                                                }));
                                      });
                                    });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0, vertical: 10),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: color,
                                    // borderRadius:
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$index',
                                      style: const TextStyle(
                                          decoration: TextDecoration.none,
                                          color: Colors.white,
                                          fontSize: 12),
                                      // textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      )
                    : const SizedBox.shrink(),

                // orientation == Orientation.landscape
                // ? Row(
                //     children: [
                //       ...lowerRightTeeth
                //           .map((ele) => Padding(
                //                 padding: const EdgeInsets.all(8.0),
                //                 child: Container(
                //                   height: 20,
                //                   width: 20,
                //                   decoration: BoxDecoration(
                //                       color: Colors.green,
                //                       shape: BoxShape.circle),
                //                   child: Center(
                //                     child: Text(
                //                       '$ele',
                //                       style: const TextStyle(
                //                           decoration: TextDecoration.none,
                //                           color: Colors.white,
                //                           fontSize: 12),
                //                       // textAlign: TextAlign.center,
                //                     ),
                //                   ),
                //                 ),
                //               ))
                //           .toList(),
                //     ],
                //   )
                // : const SizedBox.shrink(),

                const SizedBox(
                  height: 30,
                ),
                orientation == Orientation.landscape
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: GlobalVariables.lightBlueColor),
                        onPressed: () async {
                          // Map<int, List<String>> allTooth = {};
                          // allTooth.addAll(adultUpperLeftTeethMap);
                          // allTooth.addAll(adultUpperRightTeethMap);
                          // allTooth.addAll(adultLowerLeftTeethMap);
                          // allTooth.addAll(adultLowerRightTeethMap);

                          // print("the values are $allTooth");

                          DoctorService doctorService = DoctorService();
                          await doctorService.testDentalDetails();
                        },
                        child: const Text(
                          "Submit",
                          style: TextStyle(color: Colors.white),
                        ))
                    : const SizedBox.shrink(),
                orientation == Orientation.portrait
                    ? Padding(
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15, top: 200),
                        child: IconButton(
                          onPressed: () {
                            SystemChrome.setPreferredOrientations(
                                [DeviceOrientation.landscapeLeft]);
                          },
                          icon: const Icon(
                            Icons.rotate_90_degrees_cw_outlined,
                          ),
                          iconSize: 40,
                          color: GlobalVariables.lightBlueColor,
                        ),
                      )
                    : const SizedBox.shrink(),
                orientation == Orientation.portrait
                    ? GestureDetector(
                        onTap: () {
                          SystemChrome.setPreferredOrientations(
                              [DeviceOrientation.landscapeLeft]);
                        },
                        child: const Padding(
                          padding:
                              EdgeInsets.only(left: 15.0, right: 15, top: 20),
                          child: Text(
                            "Rotate Your Phone",
                            style: TextStyle(
                                color: GlobalVariables.lightBlueColor,
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.none),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),

                // orientation == Orientation.portrait
                //     ? Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //         children: [
                //           Column(
                //             children: [
                //               ...upperLeftTeeth
                //                   .map((ele) => Padding(
                //                         padding: const EdgeInsets.all(8.0),
                //                         child: Container(
                //                           height: 50,
                //                           width: 50,
                //                           decoration: const BoxDecoration(
                //                               color: Colors.green,
                //                               shape: BoxShape.circle),
                //                           child: Center(
                //                             child: Text(
                //                               '$ele',
                //                               style: const TextStyle(
                //                                   decoration:
                //                                       TextDecoration.none,
                //                                   color: Colors.white,
                //                                   fontSize: 14),
                //                               // textAlign: TextAlign.center,
                //                             ),
                //                           ),
                //                         ),
                //                       ))
                //                   .toList(),
                //             ],
                //           ),
                //           Container(
                //             height: 500,
                //             child: const VerticalDivider(
                //               color: Colors.black,
                //               // width: 2,
                //               thickness: 2,
                //               // indent: 500,
                //             ),
                //           ),
                //           Column(
                //             children: [
                //               ...upperRightTeeth
                //                   .map((ele) => Padding(
                //                         padding: const EdgeInsets.all(8.0),
                //                         child: Container(
                //                           height: 50,
                //                           width: 50,
                //                           color: Colors.green,
                //                           child: Center(
                //                             child: Text(
                //                               '$ele',
                //                               style: const TextStyle(
                //                                   decoration:
                //                                       TextDecoration.none,
                //                                   color: Colors.white,
                //                                   fontSize: 14),
                //                               // textAlign: TextAlign.center,
                //                             ),
                //                           ),
                //                         ),
                //                       ))
                //                   .toList(),
                //             ],
                //           )
                //         ],
                //       )
                //     : const SizedBox.shrink(),

                // orientation == Orientation.portrait
                //     ? const Divider(
                //         thickness: 2,
                //         color: Colors.black,
                //       )
                //     : const SizedBox.shrink(),
                // orientation == Orientation.portrait
                //     ? Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //         children: [
                //           Column(
                //             children: [
                //               ...lowerLeftTeeth
                //                   .map((ele) => GestureDetector(
                //                         onTap: () {
                //                           print('$ele is clicked');
                //                         },
                //                         child: Padding(
                //                           padding: const EdgeInsets.all(8.0),
                //                           child: Container(
                //                             height: 50,
                //                             width: 50,
                //                             color: Colors.green,
                //                             child: Center(
                //                               child: Text(
                //                                 '$ele',
                //                                 style: const TextStyle(
                //                                     decoration:
                //                                         TextDecoration.none,
                //                                     color: Colors.white,
                //                                     fontSize: 14),
                //                                 // textAlign: TextAlign.center,
                //                               ),
                //                             ),
                //                           ),
                //                         ),
                //                       ))
                //                   .toList(),
                //             ],
                //           ),
                //           Container(
                //             height: 500,
                //             child: const VerticalDivider(
                //               color: Colors.black,
                //               // width: 2,
                //               thickness: 2,
                //               // indent: 500,
                //             ),
                //           ),
                //           Column(
                //             children: [
                //               ...lowerRightTeeth
                //                   .map((ele) => Padding(
                //                         padding: const EdgeInsets.all(8.0),
                //                         child: Container(
                //                           height: 50,
                //                           width: 50,
                //                           color: Colors.green,
                //                           child: Center(
                //                             child: Text(
                //                               '$ele',
                //                               style: const TextStyle(
                //                                   decoration:
                //                                       TextDecoration.none,
                //                                   color: Colors.white,
                //                                   fontSize: 14),
                //                               // textAlign: TextAlign.center,
                //                             ),
                //                           ),
                //                         ),
                //                       ))
                //                   .toList(),
                //             ],
                //           )
                //         ],
                //       )
                //     : const SizedBox.shrink()
              ],
            ),
          ));
    });
  }
}

// Center(
//   child: IconButton(
//       onPressed: () {
// Map<String, List<int>> problemMap = {
//   'AB': _abrasion,
//   'AT': _attrition,
//   'C': _crown,
//   'D': _decayed,
//   'DI': _discoloured,
//   'ER': _erosion,
//   'F': _filled,
//   '#': _fracture,
//   'M': _missing,
//   'mo1': _mo1,
//   'mo2': _mo2,
//   'mo3': _mo3,
//   'RS': _rootStump,
//   'TP': _percusionPain,
//   'EX': _extraction,
//   'R': _restoration,
//   'S': _scaling,
//   'PF': _pitAndFissureSealant,
// };

// problemMap.forEach((name, arr) {
//   convertIntArrToMap(arr: arr, problemCode: name);
// });

// print("The map is $childmap");

//use real array values this .this is just a test data

//         Map<int, List<String>> testmap = {
//           55: ['AB'],
//           54: ['AT'],
//           53: ['C'],
//           52: [],
//           51: [],
//           61: ['R'],
//           62: ['R'],
//           63: [],
//           64: [],
//           65: ['C', 'mo1', 'EX'],
//           85: ['mo1', 'EX'],
//           84: [],
//           83: ['R'],
//           82: ['D'],
//           81: [],
//           71: [],
//           72: ['R'],
//           73: [],
//           74: ['D'],
//           75: []
//         };

//         testmap.forEach((number, arr) {
//           convertStringArrtoMap(arr: arr, problemToothNumber: number);
//         });
//         print("The map is $childmap2");
//       },
//       icon: Icon(Icons.add)),
// );
