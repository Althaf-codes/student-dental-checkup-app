// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_drawing/path_drawing.dart';
import 'package:provider/provider.dart';
import 'package:xml/xml.dart';

import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/choicechip_widget.dart';
import 'package:student_dental_record_app/widgets/my_textfield.dart';
import 'package:student_dental_record_app/widgets/snackbar.dart';

class Data {
  final Size size;
  final Map<int, Tooth> teeth;
  final Map<int, List<String>> diseases;

  Data({required this.size, required this.teeth, required this.diseases});
}

class AddPatientCentalCheckup1AdultScreen extends StatefulWidget {
  final String asset;
  final Map<int, List<String>> problems;
  final bool isAdult;
  final Patient patient;
  const AddPatientCentalCheckup1AdultScreen({
    Key? key,
    required this.asset,
    required this.problems,
    required this.isAdult,
    required this.patient,
  }) : super(key: key);

  @override
  State<AddPatientCentalCheckup1AdultScreen> createState() =>
      _DentalDetailScreenState();
}

class _DentalDetailScreenState
    extends State<AddPatientCentalCheckup1AdultScreen> {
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

  final List<String> _problemCode = [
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

  final Map<String, List<int>> _diseaseArr = {
    'AB': [],
    'AT': [],
    'C': [],
    'D': [],
    'DI': [],
    'ER': [],
    'F': [],
    '#': [],
    'M': [],
    'MO1': [],
    'MO2': [],
    'MO3': [],
    'RS': [],
    'TP': [],
    'EX': [],
    'R': [],
    'S': [],
    'PF': [],
  };

  void convertStringArrtoMap(
      {required List<String> arr, required int problemToothNumber}) {
    for (var element in arr) {
      if (_diseaseArr.containsKey(element)) {
        _diseaseArr[element]!.add(problemToothNumber);
      } else {
        _diseaseArr[element] = [problemToothNumber];
      }
    }
  }

  late TextEditingController _patientSummaryController;
  bool isEverthingCrct = false;

  Data data = Data(
    size: Size.zero,
    teeth: {},
    diseases: {},
  );

  // List<Widget> toothWidget = [];
  // void parseToothDataToWidget({required Data data}) {
  //   data.teeth.forEach((key, tooth) {
  //     tooth.diseases = data.diseases[key] ?? [];
  //     Color color;
  //     switch (tooth.diseases.length) {
  //       case 0:
  //         color = Colors.white;
  //         break;
  //       case 1:
  //         color = Colors.yellow;
  //         break;
  //       case 2:
  //         color = Colors.orange;
  //         break;
  //       default:
  //         color = Colors.red;
  //         break;
  //     }
  //     toothWidget.add(Positioned.fromRect(
  //       rect: tooth.rect,
  //       child: Tooltip(
  //         message:
  //             'Tooth No: \n${tooth.id})}', //, 'tooth\n${widget.idToString(key)}',
  //         textAlign: TextAlign.center,
  //         preferBelow: false,
  //         decoration: const BoxDecoration(
  //           color: Colors.black87,
  //           border:
  //               Border.symmetric(horizontal: BorderSide(color: Colors.white54)),
  //         ),
  //         child: AnimatedContainer(
  //           duration: const Duration(milliseconds: 750),
  //           clipBehavior: Clip.antiAlias,
  //           decoration: ShapeDecoration(
  //             color: tooth.selected ? Colors.green : color,
  //             shadows: tooth.selected
  //                 ? [const BoxShadow(blurRadius: 4, offset: Offset(0, 6))]
  //                 : null,
  //             shape: ToothBorder(tooth),
  //           ),
  //           child: Material(
  //             type: MaterialType.transparency,
  //             child: InkWell(
  //               splashColor:
  //                   tooth.selected ? Colors.white : Colors.teal.shade400,
  //               highlightColor: Colors.transparent,
  //               onTap: () {
  //                 showDialog(
  //                   barrierDismissible: false,
  //                   context: context,
  //                   builder: (context) {
  //                     return StatefulBuilder(
  //                         builder: (stfContext, stfSetState) {
  //                       return AlertDialog(
  //                         insetPadding: const EdgeInsets.symmetric(
  //                             horizontal: 40, vertical: 80),
  //                         clipBehavior: Clip.antiAliasWithSaveLayer,
  //                         title: Text('Tooth ${key} Problems'),
  //                         content: customChoiceChipForDentalFormula(
  //                             title: 'Enter Problems ',
  //                             arr: problemCode,
  //                             selectedArr: adultmap1[key]!,
  //                             ontap: (String selectedField) {
  //                               if (!adultmap1[key]!.contains(selectedField)) {
  //                                 if (adultmap1[key]!.length <
  //                                     adultmap1[key]!.length + 1) {
  //                                   adultmap1[key]!.add(selectedField);
  //                                   stfSetState(() {});
  //                                   print(adultmap1[key]);
  //                                 }
  //                               } else {
  //                                 adultmap1[key]!.removeWhere(
  //                                     (element) => element == selectedField);
  //                                 stfSetState(() {});
  //                                 print(adultmap1[key]);
  //                               }
  //                             }),
  //                         actions: [
  //                           TextButton(
  //                             onPressed: () {
  //                               setState(() {
  //                                 // tooth.selected = false;
  //                               });
  //                               Navigator.of(context).pop();
  //                             },
  //                             child: Text('Close'),
  //                           ),
  //                         ],
  //                       );
  //                     });
  //                   },
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //       ),
  //     ));
  //   });
  // }
  late ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _patientSummaryController = TextEditingController();

    _patientSummaryController.text = widget.patient.summary ?? '';
    _scrollController = ScrollController();
    loadTeeth(widget.asset).then((value) {
      print("The Data in initstate is ${value.toString()}");
      setState(() => data = value);

      // parseToothDataToWidget(data: data);
    });
  }

  @override
  void dispose() {
    _patientSummaryController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (data.size == Size.zero) {
      return const Center(
          child: CircularProgressIndicator.adaptive(
        backgroundColor: Colors.black,
      ));
    }
    // parseToothDataToWidget(data: data);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: GlobalVariables.lightBlueColor,
          title: const Text(
            'Edit Dental Details ',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14),
          ),
          leading: BackButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context, widget.patient);
            },
          )),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            Card(
              child: FittedBox(
                child: SizedBox.fromSize(
                  size: Size(data.size.width, widget.isAdult ? 800 : 500),
                  child: Stack(
                    children: [
                      // ...toothWidget,
                      ...data.teeth.entries.map((ele) {
                        final key = ele.key;
                        final tooth = ele.value;
                        // print(
                        //     "The data is Key : ${ele.key}} and value:  ${data.diseases[key]}");
                        tooth.diseases = data.diseases[key] ?? [];

                        Color color;
                        switch (tooth.diseases.length) {
                          case 0:
                            color = Colors.white;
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
                        return Positioned.fromRect(
                          rect: tooth.rect,
                          child: Tooltip(
                            message:
                                'Tooth No: \n${tooth.id})}', //, 'tooth\n${widget.idToString(key)}',
                            textAlign: TextAlign.center,
                            preferBelow: false,
                            decoration: const BoxDecoration(
                              color: Colors.black87,
                              border: Border.symmetric(
                                  horizontal:
                                      BorderSide(color: Colors.white54)),
                            ),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 750),
                              clipBehavior: Clip.antiAlias,
                              decoration: ShapeDecoration(
                                color: tooth.selected ? Colors.green : color,
                                shadows: tooth.selected
                                    ? [
                                        const BoxShadow(
                                            blurRadius: 4, offset: Offset(0, 6))
                                      ]
                                    : null,
                                shape: ToothBorder(tooth),
                              ),
                              child: Material(
                                type: MaterialType.transparency,
                                child: InkWell(
                                  splashColor: tooth.selected
                                      ? Colors.white
                                      : Colors.teal.shade400,
                                  highlightColor: Colors.transparent,
                                  onTap: () {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) {
                                        return StatefulBuilder(
                                            builder: (stfContext, stfSetState) {
                                          return AlertDialog(
                                            backgroundColor: Colors.white,
                                            insetPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 40,
                                                    vertical: 80),
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            title:
                                                Text('Tooth ${key} Problems'),
                                            content:
                                                //  widget.isAdult
                                                //     ?
                                                customChoiceChipForDentalFormula(
                                                    title: 'Enter Problems ',
                                                    arr: _problemCode,
                                                    selectedArr:
                                                        data.diseases[key]!,
                                                    ontap:
                                                        (String selectedField) {
                                                      if (!data.diseases[key]!
                                                          .contains(
                                                              selectedField)) {
                                                        if (data.diseases[key]!
                                                                .length <=
                                                            _problemCode
                                                                .length) {
                                                          data.diseases[key]!
                                                              .add(
                                                                  selectedField);

                                                          stfSetState(() {});

                                                          print(data
                                                              .diseases[key]);
                                                        }
                                                      } else {
                                                        data.diseases[key]!
                                                            .removeWhere(
                                                                (element) =>
                                                                    element ==
                                                                    selectedField);
                                                        stfSetState(() {});
                                                        print(
                                                            data.diseases[key]);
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
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                      ...data.teeth.entries.map((ele) {
                        final tooth = ele.value;
                        return Positioned(
                          left: tooth.textPos.dx - 6,
                          top: tooth.textPos.dy - 8,
                          child: Text(
                            tooth.id.toString(),
                            style: const TextStyle(
                              fontFamily: 'Arial',
                              fontSize: 15,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
            myTextField(
                controller: _patientSummaryController,
                label: 'Patient Summary',
                hintText: "Enter Patient Summary",
                prefixIcon: Icons.note_add_outlined,
                maxlines: 15,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'This field is Required';
                  } else {
                    return null;
                  }
                }),
            SizedBox(
              height: 30,
            ),
            Builder(builder: (context) {
              return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: GlobalVariables.blueColor),
                  onPressed: () async {
                    data.diseases.forEach((number, arr) {
                      convertStringArrtoMap(
                          arr: arr, problemToothNumber: number);
                    });
                    if (_patientSummaryController.text.isEmpty) {
                      showSnackBar(context, 'Enter Patient Summary');
                    } else {
                      setState(() {
                        isEverthingCrct = true;
                      });
                    }

                    Patient _patient = Patient(
                      schoolId: widget.patient.schoolId,
                      schoolName: widget.patient.schoolName,
                      patientId: widget.patient.patientId,
                      name: widget.patient.name,
                      patientPhoneNo: widget.patient.patientPhoneNo,
                      date: widget.patient.date,
                      age: widget.patient.age,
                      gender: widget.patient.gender,
                      height: widget.patient.height,
                      weight: widget.patient.weight,
                      hasVisitedDentist: widget.patient.hasVisitedDentist,
                      noOfBrushingTimes: widget.patient.noOfBrushingTimes,
                      brushingWith: widget.patient.brushingWith,
                      habits: widget.patient.habits,
                      medicalHistory: widget.patient.medicalHistory,
                      hasFormFilled: widget.patient.hasFormFilled,
                      hasDentalHistoryFilled:
                          widget.patient.hasDentalHistoryFilled,
                      isAdult: widget.isAdult,
                      ab: _diseaseArr['AB'],
                      at: _diseaseArr['AT'],
                      c: _diseaseArr['C'],
                      d: _diseaseArr['D'],
                      di: _diseaseArr['DI'],
                      er: _diseaseArr['ER'],
                      f: _diseaseArr['F'],
                      fracture: _diseaseArr['#'],
                      m: _diseaseArr['M'],
                      mo1: _diseaseArr['MO1'],
                      mo2: _diseaseArr['MO2'],
                      mo3: _diseaseArr['MO3'],
                      rs: _diseaseArr['RS'],
                      tp: _diseaseArr['TP'],
                      ex: _diseaseArr['EX'],
                      r: _diseaseArr['R'],
                      s: _diseaseArr['S'],
                      pf: _diseaseArr['PF'],
                      hasDentalCheckupDone: true,
                      summary: _patientSummaryController.text,
                    );

                    isEverthingCrct
                        ? Provider.of<DoctorProvider>(context, listen: false)
                            .updatePatient(patient: _patient, context: context)
                            .then((val) {
                            if (val) {
                              Navigator.pop(context, _patient);
                            }
                          })
                        : showSnackBar(context, 'All fields are mandatory');
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(color: Colors.white),
                  ));
            }),
            SizedBox(
              height: 200,
            ),
          ],
        ),
      ),
    );
  }

  Future<Data> loadTeeth(String asset) async {
    final xml = await rootBundle.loadString(asset);

    final doc = XmlDocument.parse(xml);
    final viewBox = doc.rootElement.getAttribute('viewBox')!.split(' ');
    final w = double.parse(viewBox[2]);
    final h = double.parse(viewBox[3]);

    final teeth = doc.rootElement.findAllElements('path');
    final teethNumber = doc.rootElement.findAllElements('text');
    print('loaded ${teeth.length} paths');
    return Data(
      size: Size(w, h),
      teeth: <int, Tooth>{
        for (final tooth in teeth)
          int.parse(tooth.getAttribute('id')!): Tooth(
              int.parse(tooth.getAttribute('id')!),
              parseSvgPathData(tooth.getAttribute('d')!),
              Offset(
                double.parse(teethNumber
                    .where((ele) =>
                        ele.getAttribute('id') == tooth.getAttribute('id'))
                    .first
                    .getAttribute('x')!),
                double.parse(teethNumber
                    .where((ele) =>
                        ele.getAttribute('id') == tooth.getAttribute('id'))
                    .first
                    .getAttribute('y')!),
              )),
      },
      diseases: widget.problems,
    );
  }
}

// class Tooth {
//   Tooth(Path originalPath) {
//     rect = originalPath.getBounds();
//     path = originalPath.shift(-rect.topLeft);
//   }

//   late final Path path;
//   late final Rect rect;
//   bool selected = false;
// }

class Tooth {
  final int id;
  late final Path path;
  late final Rect rect;
  final Offset textPos;
  bool selected = false;
  List<String> diseases = [];

  Tooth(
    this.id,
    Path originalPath,
    this.textPos,
  ) {
    rect = originalPath.getBounds();
    path = originalPath.shift(-rect.topLeft);
  }

  // Tooth.fromPath(this.id, Path originalPath, this.textPos) {
  //   rect = originalPath.getBounds();
  //   path = originalPath.shift(-rect.topLeft);
  // }
  factory Tooth.fromPath(int id, Path originalPath, Offset textPos) {
    return Tooth(id, originalPath, textPos);
  }
}

class ToothBorder extends ShapeBorder {
  const ToothBorder(this.tooth);

  final Tooth tooth;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return rect.topLeft == Offset.zero
        ? tooth.path
        : tooth.path.shift(rect.topLeft);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.black54;
    canvas.drawPath(getOuterPath(rect), paint);

    // final textPainter = TextPainter(
    //   text: TextSpan(
    //     text: tooth.id.toString(),
    //     style: const TextStyle(
    //       fontFamily: 'Arial',
    //       fontSize: 15,
    //       color: Colors.black,
    //       fontWeight: FontWeight.bold,
    //     ),
    //   ),
    //   textAlign: TextAlign.center,
    //   textDirection: TextDirection.ltr,
    // );

    // textPainter.layout(minWidth: 0, maxWidth: double.infinity);

    // final offset = tooth.textPos;
    // textPainter.paint(
    //     canvas, offset - Offset(textPainter.width / 2, textPainter.height / 2));
  }

  @override
  ShapeBorder scale(double t) => this;
}
