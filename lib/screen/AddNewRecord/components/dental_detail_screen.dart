// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_drawing/path_drawing.dart';
import 'package:xml/xml.dart';

import 'package:student_dental_record_app/constants/global_variables.dart';

class Data {
  final Size size;
  final Map<int, Tooth> teeth;
  final Map<int, List<String>> diseases;
  Data({required this.size, required this.teeth, required this.diseases});
}

class DentalDetailScreen extends StatefulWidget {
  final String asset;
  final Map<int, List<String>> diseases;
  final bool isAdult;

  const DentalDetailScreen({
    Key? key,
    required this.asset,
    required this.diseases,
    required this.isAdult,
  }) : super(key: key);

  @override
  State<DentalDetailScreen> createState() => _DentalDetailScreenState();
}

class _DentalDetailScreenState extends State<DentalDetailScreen> {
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

  Data data = Data(
    size: Size.zero,
    teeth: {},
    diseases: {},
  );

  @override
  void initState() {
    super.initState();
    loadTeeth(widget.asset).then((value) {
      setState(() => data = value);
      // parseToothDataToWidget(data: data);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (data.size == Size.zero) return const UnconstrainedBox();
    // parseToothDataToWidget(data: data);

    return Card(
      // color: Colors.blue[100],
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
                // "The data is Key : ${ele.key}} and value:  ${data.diseases[key]}");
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
                          horizontal: BorderSide(color: Colors.white54)),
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
                            print('tooth ${tooth.id} pressed (id $key)');
                            setState(() {
                              tooth.selected = !tooth.selected;
                            });

                            showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (context) {
                                return StatefulBuilder(
                                    builder: (stfContext, stfSetState) {
                                  return AlertDialog(
                                    backgroundColor: Colors.white,
                                    insetPadding: const EdgeInsets.symmetric(
                                        horizontal: 40, vertical: 80),
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    title: tooth.diseases.isEmpty
                                        ? const Text(
                                            'No Problems Found',
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          )
                                        : Text(
                                            'Tooth $key Problems',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                    content:
                                        // customChoiceChipForDentalFormula(
                                        //             title: 'Enter Problems ',
                                        //             arr: problemCode,
                                        //             selectedArr: adultmap1[key]!,
                                        //             ontap: (String selectedField) {
                                        //               if (!adultmap1[key]!.contains(selectedField)) {
                                        //                 if (adultmap1[key]!.length <
                                        //                     adultmap1[key]!.length + 1) {
                                        //                   adultmap1[key]!.add(selectedField);
                                        //                   stfSetState(() {});
                                        //                   print(adultmap1[key]);
                                        //                 }
                                        //               } else {
                                        //                 adultmap1[key]!.removeWhere(
                                        //                     (element) => element == selectedField);
                                        //                 stfSetState(() {});
                                        //                 print(adultmap1[key]);
                                        //               }
                                        //             }),

                                        Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: tooth.diseases.isEmpty
                                          ? [
                                              const Center(
                                                child: Text(
                                                  "It's Perfectly Alright",
                                                  style: TextStyle(
                                                      color: GlobalVariables
                                                          .lightBlueColor,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              )
                                            ]
                                          : tooth.diseases.map((disease) {
                                              return Padding(
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                  child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 4,
                                                          horizontal: 8),
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color:
                                                                  Colors.black),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(3)),
                                                      child: Text(
                                                        disease,
                                                        style: const TextStyle(
                                                            color: GlobalVariables
                                                                .lightBlueColor,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                      )));
                                            }).toList(),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            tooth.selected = false;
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
              // Padding(
              //   padding:
              //       const EdgeInsets.symmetric(horizontal: 125, vertical: 150),
              //   child: Center(
              //     child: Builder(builder: (context) {
              //       final selected = data.teeth.entries
              //           .where((e) => e.value.selected)
              //           .map((e) => Text(e.value.diseases.toString()))
              //           .toList();
              //       // Text('${e.key}')) //widget.idToString(e.key)))
              //       // .toList();
              //       return DefaultTextStyle(
              //         style: Theme.of(context).textTheme.headlineMedium!,
              //         textAlign: TextAlign.center,
              //         child: AnimatedOpacity(
              //           duration: const Duration(milliseconds: 500),
              //           opacity: selected.isNotEmpty ? 1 : 0,
              //           child: DecoratedBox(
              //             decoration: const BoxDecoration(
              //               border: Border.symmetric(
              //                   horizontal: BorderSide(
              //                       width: 3, color: Colors.black26)),
              //             ),
              //             child: ListView(
              //               shrinkWrap: true,
              //               children: selected,
              //             ),
              //           ),
              //         ),
              //       );
              //     }),
              //   ),
              // ),

              // Builder(builder: (context) {
              //   final selected = data.teeth.entries
              //       .where((e) => e.value.selected)
              //       .map((e) => Text(e.value.diseases.toString()))
              //       .toList();
              //   return Padding(
              //     padding: const EdgeInsets.symmetric(
              //         horizontal: 125, vertical: 150),
              //     child: Center(
              //       child: customChoiceChipForDentalFormula(
              //           title: 'Enter Problems ',
              //           arr: problemCode,
              //           selectedArr: c55,
              //           ontap: (String selectedField) {
              //             if (!c55.contains(selectedField)) {
              //               if (c55.length < c55.length + 1) {
              //                 c55.add(selectedField);
              //                 setState(() {});
              //                 print(c55);
              //               }
              //             } else {
              //               c55.removeWhere(
              //                   (element) => element == selectedField);
              //               setState(() {});
              //               print(c55);
              //             }
              //           }),
              //     ),
              //   );
              // })
            ],
          ),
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
      diseases: widget.diseases,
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

// class ToothBorder extends CustomPainter {
//   const ToothBorder(this.tooth);

//   final Tooth tooth;

//   @override
//   EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

//   @override
//   Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
//       getOuterPath(rect);

//   @override
//   Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
//     return rect.topLeft == Offset.zero
//         ? tooth.path
//         : tooth.path.shift(rect.topLeft);
//   }

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2
//       ..color = Colors.black54;
//     canvas.drawPath(tooth.path, paint);

//     final textPainter = TextPainter(
//       text: TextSpan(
//         text: tooth.id.toString(),
//         style: const TextStyle(
//           fontFamily: 'Arial',
//           fontSize: 15,
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       textAlign: TextAlign.center,
//       textDirection: TextDirection.ltr,
//     );

//     textPainter.layout(minWidth: 0, maxWidth: 500);

//     final offset = tooth.textPos;
//     textPainter.paint(
//         canvas, offset - Offset(textPainter.width / 2, textPainter.height / 2));
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return true;
//   }
// }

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
      ..color = Colors.black;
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

    // textPainter.layout(minWidth: 0, maxWidth: 500);

    // final offset = tooth.textPos;
    // textPainter.paint(
    //     canvas, offset - Offset(textPainter.width / 2, textPainter.height / 2));
  }

  @override
  ShapeBorder scale(double t) => this;
}
