import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/analytics_model.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/screen/Home/components/bar_chart_screen.dart';
import 'package:student_dental_record_app/services/analytics_service.dart';

import 'package:student_dental_record_app/widgets/drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _scrollcontroller1;
  late ScrollController _scrollcontroller2;
  late ScrollController _scrollcontroller3;
  final AnalyticsService _analyticsService = AnalyticsService();

  late TextEditingController _textEditingController;

  @override
  void initState() {
    _scrollcontroller1 = ScrollController();
    _scrollcontroller2 = ScrollController();
    _scrollcontroller3 = ScrollController();
    _textEditingController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    _scrollcontroller1.dispose();
    _scrollcontroller2.dispose();
    _scrollcontroller3.dispose();
    _textEditingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: const MyDrawer(),
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          leading: Builder(
              builder: (context) => IconButton(
                    icon: const Icon(
                      Icons.segment_outlined,
                      color: GlobalVariables.lightBlueColor,
                    ),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  )),
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          centerTitle: true,
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: const CircleAvatar(
                backgroundColor: GlobalVariables.lightBlueColor,
                radius: 20,
                backgroundImage: NetworkImage(
                    'https://media.istockphoto.com/id/177373093/photo/indian-male-doctor.jpg?s=612x612&w=0&k=20&c=5FkfKdCYERkAg65cQtdqeO_D0JMv6vrEdPw3mX1Lkfg=')),
          ),
          //  const Text(
          //   'SMVMCH Dental',
          //   style: TextStyle(
          //       color: Colors.white,
          //       fontSize: 15,
          //       fontWeight: FontWeight.w400,
          //       letterSpacing: 1),
          // ),
          actions: [
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: GlobalVariables.lightBlueColor,
                ))
          ],
        ),
        body: Consumer<DoctorProvider>(
            builder: (BuildContext context, value, Widget? child) {
          Doctor? doctorDetails = value.doctor;

          return ScrollConfiguration(
            behavior:
                ScrollConfiguration.of(context).copyWith(scrollbars: false),
            child: SingleChildScrollView(
              controller: _scrollcontroller1,
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, top: 20, right: 8, bottom: 8),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                            text: 'Hello,',
                            style: TextStyle(
                                color: Colors.indigo[300],
                                fontSize: 22,
                                fontWeight: FontWeight.w300),
                            children: [
                              TextSpan(
                                  text: ' ${doctorDetails?.name ?? ''}',
                                  style: TextStyle(
                                      color: Colors.indigo[900],
                                      fontSize: 23,
                                      fontWeight: FontWeight.w700)),
                            ]),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_pin,
                        color: Colors.indigo[900],
                        size: 14,
                      ),
                      Text(
                        'Puducherry,India',
                        style: TextStyle(
                            color: Colors.indigo[300],
                            fontSize: 12,
                            fontWeight: FontWeight.w400),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 70,
                    width: MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: _textEditingController,
                        decoration: InputDecoration(
                          // helperText: 'Search By Id',
                          label: const Text('Search Patient, Schools'),
                          labelStyle: TextStyle(
                              color: Colors.indigo[300],
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                          hintText: 'Enter Patient ID',
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                                color: GlobalVariables.lightBlueColor),
                            borderRadius: BorderRadius.all(Radius.circular(18)
                                // topLeft: Radius.circular(18),
                                // bottomLeft: Radius.circular(18)
                                ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.red,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: IconButton(
                              onPressed: () async {},
                              icon: Icon(
                                Icons.search_outlined,
                                color: Colors.indigo[900],
                              )),
                          // suffixIcon: GestureDetector(
                          //   child: Container(
                          //     height: 70,
                          //     width: 1,
                          //     color: Colors.indigo[900],
                          //   ),
                          // )
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Recent Schools",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                wordSpacing: 1,
                                color: Colors.indigo[900],
                                fontSize: 14,
                                fontWeight: FontWeight.w500)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text("See all",
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                    wordSpacing: 1,
                                    color: Colors.indigo[900],
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Icon(
                                Icons.arrow_forward_ios_outlined,
                                size: 10,
                                color: Colors.indigo[900],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  FutureBuilder<List<School>>(
                      future: _analyticsService.getSchoolStudentCounts(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Text('No data available');
                        }
                        return SizedBox(
                          height: 180,
                          width: MediaQuery.of(context).size.width,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            controller: _scrollcontroller2,
                            itemCount: snapshot.data?.length ?? 0,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              School school = snapshot.data![index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 150,
                                  width: 150,
                                  padding: EdgeInsets.only(
                                      top: 15, right: 8, left: 10, bottom: 8),
                                  decoration: BoxDecoration(
                                      color: index % 2 == 0
                                          ? Colors.blue[100]
                                          : Colors.orange[100],
                                      borderRadius: BorderRadius.circular(18)),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        school.name,
                                        style: TextStyle(
                                            color: Colors.indigo[900],
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                        maxLines: 2,
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                            text: 'Total Students :',
                                            style: TextStyle(
                                                color: Colors.indigo[300],
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400),
                                            children: [
                                              TextSpan(
                                                  text: school
                                                      .totalStudentsCount
                                                      .toString(),
                                                  style: TextStyle(
                                                      color: Colors.indigo[900],
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                            ]),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white),
                                        child: Text(
                                          'View',
                                          style: TextStyle(
                                              color: Colors.indigo[900],
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500),
                                        ),
                                        onPressed: () {},
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                            // children: [
                            //   Padding(
                            //     padding: const EdgeInsets.all(8.0),
                            //     child: Container(
                            //       height: 150,
                            //       width: 150,
                            //       padding: EdgeInsets.only(
                            //           top: 15, right: 8, left: 10, bottom: 8),
                            //       decoration: BoxDecoration(
                            //           color: Colors.blue[100],
                            //           borderRadius: BorderRadius.circular(18)),
                            //       child: Column(
                            //         crossAxisAlignment: CrossAxisAlignment.start,
                            //         children: [
                            //           Text(
                            //             'Kolping.Mat.Hr.Sec.School',
                            //             style: TextStyle(
                            //                 color: Colors.indigo[900],
                            //                 fontSize: 14,
                            //                 fontWeight: FontWeight.w500),
                            //             maxLines: 2,
                            //           ),
                            //           const SizedBox(
                            //             height: 15,
                            //           ),
                            //           RichText(
                            //             textAlign: TextAlign.center,
                            //             text: TextSpan(
                            //                 text: 'Total Students :',
                            //                 style: TextStyle(
                            //                     color: Colors.indigo[300],
                            //                     fontSize: 10,
                            //                     fontWeight: FontWeight.w400),
                            //                 children: [
                            //                   TextSpan(
                            //                       text: '10',
                            //                       style: TextStyle(
                            //                           color: Colors.indigo[900],
                            //                           fontSize: 12,
                            //                           fontWeight:
                            //                               FontWeight.w600)),
                            //                 ]),
                            //           ),
                            //           const SizedBox(
                            //             height: 20,
                            //           ),
                            //           ElevatedButton(
                            //             style: ElevatedButton.styleFrom(
                            //                 backgroundColor: Colors.white),
                            //             child: Text(
                            //               'View',
                            //               style: TextStyle(
                            //                   color: Colors.indigo[900],
                            //                   fontSize: 12,
                            //                   fontWeight: FontWeight.w500),
                            //             ),
                            //             onPressed: () {},
                            //           )
                            //         ],
                            //       ),
                            //     ),
                            //   ),
                            //   Padding(
                            //     padding: const EdgeInsets.all(8.0),
                            //     child: Container(
                            //       height: 150,
                            //       width: 150,
                            //       padding: EdgeInsets.only(
                            //           top: 15, right: 8, left: 10, bottom: 8),
                            //       decoration: BoxDecoration(
                            //           color: Colors.orange[100],
                            //           borderRadius: BorderRadius.circular(18)),
                            //       child: Column(
                            //         crossAxisAlignment: CrossAxisAlignment.start,
                            //         children: [
                            //           Text(
                            //             'Madagadipet.Govt.Hr.Sec.School',
                            //             style: TextStyle(
                            //                 color: Colors.indigo[900],
                            //                 fontSize: 14,
                            //                 fontWeight: FontWeight.w500),
                            //             maxLines: 2,
                            //           ),
                            //           const SizedBox(
                            //             height: 15,
                            //           ),
                            //           RichText(
                            //             textAlign: TextAlign.center,
                            //             text: TextSpan(
                            //                 text: 'Total Students :',
                            //                 style: TextStyle(
                            //                     color: Colors.indigo[300],
                            //                     fontSize: 10,
                            //                     fontWeight: FontWeight.w400),
                            //                 children: [
                            //                   TextSpan(
                            //                       text: '17',
                            //                       style: TextStyle(
                            //                           color: Colors.indigo[900],
                            //                           fontSize: 12,
                            //                           fontWeight:
                            //                               FontWeight.w600)),
                            //                 ]),
                            //           ),
                            //           const SizedBox(
                            //             height: 20,
                            //           ),
                            //           ElevatedButton(
                            //             style: ElevatedButton.styleFrom(
                            //                 backgroundColor: Colors.white),
                            //             child: Text(
                            //               'View',
                            //               style: TextStyle(
                            //                   color: Colors.indigo[900],
                            //                   fontSize: 12,
                            //                   fontWeight: FontWeight.w500),
                            //             ),
                            //             onPressed: () {},
                            //           )
                            //         ],
                            //       ),
                            //     ),
                            //   ),
                            //   Padding(
                            //     padding: const EdgeInsets.all(8.0),
                            //     child: Container(
                            //       height: 150,
                            //       width: 150,
                            //       padding: EdgeInsets.only(
                            //           top: 15, right: 8, left: 10, bottom: 8),
                            //       decoration: BoxDecoration(
                            //           color: Colors.blue[100],
                            //           borderRadius: BorderRadius.circular(18)),
                            //       child: Column(
                            //         crossAxisAlignment: CrossAxisAlignment.start,
                            //         children: [
                            //           Text(
                            //             'Alpha.Hr.Sec.School',
                            //             style: TextStyle(
                            //                 color: Colors.indigo[900],
                            //                 fontSize: 14,
                            //                 fontWeight: FontWeight.w500),
                            //             maxLines: 2,
                            //           ),
                            //           const SizedBox(
                            //             height: 15,
                            //           ),
                            //           RichText(
                            //             textAlign: TextAlign.center,
                            //             text: TextSpan(
                            //                 text: 'Total Students :',
                            //                 style: TextStyle(
                            //                     color: Colors.indigo[300],
                            //                     fontSize: 10,
                            //                     fontWeight: FontWeight.w400),
                            //                 children: [
                            //                   TextSpan(
                            //                       text: '15',
                            //                       style: TextStyle(
                            //                           color: Colors.indigo[900],
                            //                           fontSize: 12,
                            //                           fontWeight:
                            //                               FontWeight.w600)),
                            //                 ]),
                            //           ),
                            //           const SizedBox(
                            //             height: 20,
                            //           ),
                            //           ElevatedButton(
                            //             style: ElevatedButton.styleFrom(
                            //                 backgroundColor: Colors.white),
                            //             child: Text(
                            //               'View',
                            //               style: TextStyle(
                            //                   color: Colors.indigo[900],
                            //                   fontSize: 12,
                            //                   fontWeight: FontWeight.w500),
                            //             ),
                            //             onPressed: () {},
                            //           )
                            //         ],
                            //       ),
                            //     ),
                            //   )
                            // ],
                          ),
                        );
                      }),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Patients with Cavities",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            wordSpacing: 1,
                            color: Colors.indigo[900],
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  FutureBuilder<List<StudentAgeData>>(
                    future: _analyticsService.getAgesWithProblems(
                        problemCode: 'EX'),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Text('No data available');
                      }

                      // return Container(
                      //   height: 300,
                      //   padding: EdgeInsets.all(16),
                      //   child: BarChart(
                      //     BarChartData(
                      //       alignment: BarChartAlignment.spaceAround,
                      //       maxY: (snapshot.data!
                      //                   .map((e) => e.count)
                      //                   .reduce((a, b) => a > b ? a : b) +
                      //               1)
                      //           .toDouble(),
                      //       barTouchData: BarTouchData(enabled: false),
                      //       titlesData: const FlTitlesData(
                      //         leftTitles: AxisTitles(
                      //             sideTitles: SideTitles(showTitles: true)),
                      //         bottomTitles: AxisTitles(
                      //             sideTitles: SideTitles(showTitles: true)),
                      //       ),
                      //       borderData: FlBorderData(show: false),
                      //       barGroups: snapshot.data!
                      //           .map(
                      //             (data) => BarChartGroupData(
                      //               x: data.age,
                      //               barRods: [
                      //                 BarChartRodData(
                      //                   toY: data.count.toDouble(),
                      //                   color: Colors.red,
                      //                 ),
                      //               ],
                      //             ),
                      //           )
                      //           .toList(),
                      //     ),
                      //   ),
                      return Center(
                        child: Container(
                          padding: EdgeInsets.all(8),
                          // height: 170,
                          width: MediaQuery.of(context).size.width * 0.9,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 23, 62, 94),
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  const RotatedBox(
                                    quarterTurns: -1,
                                    child: Text(
                                      'Count',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 170,
                                    width:
                                        MediaQuery.of(context).size.width * 0.5,
                                    child: BarChartScreen(
                                      studentAgeData: snapshot.data!,
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                'Age',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                      // );
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Patients with Decay",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            wordSpacing: 1,
                            color: Colors.indigo[900],
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  FutureBuilder<List<StudentAgeData>>(
                    future:
                        _analyticsService.getAgesWithProblems(problemCode: 'D'),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Text('No data available');
                      }

                      return Center(
                        child: Container(
                          padding: EdgeInsets.all(8),
                          // height: 170,
                          width: MediaQuery.of(context).size.width * 0.9,
                          decoration: BoxDecoration(
                              color: Colors.blue[100],
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  const RotatedBox(
                                    quarterTurns: -1,
                                    child: Text(
                                      'Count',
                                      style: TextStyle(
                                        color: Color.fromARGB(255, 23, 62, 94),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 170,
                                    width:
                                        MediaQuery.of(context).size.width * 0.5,
                                    child: BarChartScreen(
                                      studentAgeData: snapshot.data!,
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                'Age',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 23, 62, 94),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                      // );
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("14yr Old Facing  Problems",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            wordSpacing: 1,
                            color: Colors.indigo[900],
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  FutureBuilder<List<AgeProblemData>>(
                    future: _analyticsService
                        .getProblemsForAge(14), // Change age as needed
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                            child: CircularProgressIndicator.adaptive());
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Text('No data available');
                      }

                      return Container(
                        height: 225,
                        padding: const EdgeInsets.all(16),
                        child: PieChart(
                          PieChartData(
                            sections: snapshot.data!
                                .map(
                                  (data) => PieChartSectionData(
                                    value: data.count.toDouble(),
                                    title: data.problem,
                                    titleStyle: TextStyle(
                                        color: data.problem == '#'
                                            ? Colors.black
                                            : Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                    color: _getColorForProblem(data.problem),
                                  ),
                                )
                                .toList(),
                            centerSpaceRadius: 50,
                            sectionsSpace: 5,
                          ),
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("15yr Old Facing  Problems",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            wordSpacing: 1,
                            color: Colors.indigo[900],
                            fontSize: 14,
                            fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  FutureBuilder<List<AgeProblemData>>(
                    future: _analyticsService
                        .getProblemsForAge(15), // Change age as needed
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                            child: CircularProgressIndicator.adaptive());
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Text('No data available');
                      }

                      return Container(
                        height: 225,
                        padding: const EdgeInsets.all(16),
                        child: PieChart(
                          PieChartData(
                            sections: snapshot.data!
                                .map(
                                  (data) => PieChartSectionData(
                                    value: data.count.toDouble(),
                                    title: data.problem,
                                    titleStyle: TextStyle(
                                        color: data.problem == '#'
                                            ? Colors.black
                                            : Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                    color: _getColorForProblem(data.problem),
                                  ),
                                )
                                .toList(),
                            centerSpaceRadius: 50,
                            sectionsSpace: 5,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              // Padding(
              //   padding: const EdgeInsets.all(12.0),
              //   child: ListView.builder(
              //     controller: _scrollcontroller3,
              //     shrinkWrap: true,
              //     itemCount: 5,
              //     itemBuilder: (context, index) {
              //       return Padding(
              //         padding: const EdgeInsets.only(top: 8.0),
              //         child: Container(
              //           height: MediaQuery.of(context).size.height * 0.15,
              //           width: double.infinity,
              //           decoration: BoxDecoration(
              //               //  color: GlobalVariables.lightBlueColor,
              //               borderRadius: BorderRadius.circular(12)),
              //           child: Row(
              //             children: [
              //               Container(
              //                 height:
              //                     MediaQuery.of(context).size.height * 0.15,
              //                 width: MediaQuery.of(context).size.width * 0.45,
              //                 decoration: const BoxDecoration(
              //                   color: GlobalVariables.lightBlueColor,
              //                   borderRadius: BorderRadius.only(
              //                       topLeft: Radius.circular(12),
              //                       bottomLeft: Radius.circular(12)),
              //                 ),
              //                 child: const Padding(
              //                   padding: EdgeInsets.only(
              //                       top: 15.0, left: 6, right: 3),
              //                   child: Text(
              //                     'Arignar Anna Govt Hr Sec School.',
              //                     maxLines: 4,
              //                     style: TextStyle(
              //                         overflow: TextOverflow.ellipsis,
              //                         wordSpacing: 2,
              //                         color: GlobalVariables.whiteTextcolor,
              //                         fontSize: 11,
              //                         fontWeight: FontWeight.w600),
              //                   ),
              //                 ),
              //               ),
              //               Expanded(
              //                 child: Container(
              //                   height:
              //                       MediaQuery.of(context).size.height * 0.15,
              //                   decoration: BoxDecoration(
              //                       borderRadius: const BorderRadius.only(
              //                           topRight: Radius.circular(12),
              //                           bottomRight: Radius.circular(12)),
              //                       border: Border.all(
              //                           width: 1.5,
              //                           color:
              //                               GlobalVariables.lightBlueColor)),
              //                   child: const Padding(
              //                     padding: EdgeInsets.only(top: 10.0),
              //                     child: Column(
              //                       children: [
              //                         Padding(
              //                           padding: EdgeInsets.only(
              //                               top: 3.0, left: 6),
              //                           child: Row(
              //                             mainAxisAlignment:
              //                                 MainAxisAlignment.start,
              //                             children: [
              //                               Text(
              //                                 "Total Students : ",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w500),
              //                               ),
              //                               Text(
              //                                 "50",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w400),
              //                               )
              //                             ],
              //                           ),
              //                         ),
              //                         Padding(
              //                           padding: EdgeInsets.only(
              //                               top: 3.0, left: 6),
              //                           child: Row(
              //                             mainAxisAlignment:
              //                                 MainAxisAlignment.start,
              //                             children: [
              //                               Text(
              //                                 "Medical Advised : ",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w500),
              //                               ),
              //                               Text(
              //                                 "8",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w400),
              //                               )
              //                             ],
              //                           ),
              //                         ),
              //                         Padding(
              //                           padding: EdgeInsets.only(
              //                               top: 3.0, left: 6),
              //                           child: Row(
              //                             mainAxisAlignment:
              //                                 MainAxisAlignment.start,
              //                             children: [
              //                               Text(
              //                                 "Date : ",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w500),
              //                               ),
              //                               Text(
              //                                 "19/11/2022",
              //                                 style: TextStyle(
              //                                     color: GlobalVariables
              //                                         .lightBlueColor,
              //                                     fontSize: 11,
              //                                     fontWeight:
              //                                         FontWeight.w400),
              //                               )
              //                             ],
              //                           ),
              //                         ),
              //                       ],
              //                     ),
              //                   ),
              //                 ),
              //               )

              //   Container(
              //     height: MediaQuery.of(context).size.height * 0.1,
              //     width: MediaQuery.of(context).size.width * 0.5,
              //     decoration: BoxDecoration(
              //         //color: GlobalVariables.lightBlueColor,
              //         border: Border.all(
              //             width: 1.5,
              //             color: GlobalVariables.lightBlueColor),
              //         borderRadius: BorderRadius.only(
              //           // topRight: Radius.circular(30),
              //           bottomLeft: Radius.circular(12),
              //           bottomRight: Radius.circular(50),
              //         )),
              //     child: Padding(
              //       padding: const EdgeInsets.only(top: 3.0),
              //       child: Column(
              //         children: [
              //           Padding(
              //             padding: const EdgeInsets.only(
              //                 top: 3.0, left: 6),
              //             child: Row(
              //               mainAxisAlignment:
              //                   MainAxisAlignment.start,
              //               children: [
              //                 const Text(
              //                   "Total Students : ",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w500),
              //                 ),
              //                 Text(
              //                   "50",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w400),
              //                 )
              //               ],
              //             ),
              //           ),
              //           Padding(
              //             padding: const EdgeInsets.only(
              //                 top: 3.0, left: 6),
              //             child: Row(
              //               mainAxisAlignment:
              //                   MainAxisAlignment.start,
              //               children: [
              //                 const Text(
              //                   "Medical Advised : ",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w500),
              //                 ),
              //                 Text(
              //                   "8",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w400),
              //                 )
              //               ],
              //             ),
              //           ),
              //           Padding(
              //             padding: const EdgeInsets.only(
              //                 top: 3.0, left: 6),
              //             child: Row(
              //               mainAxisAlignment:
              //                   MainAxisAlignment.start,
              //               children: [
              //                 const Text(
              //                   "Date : ",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w500),
              //                 ),
              //                 Text(
              //                   "19/11/2022",
              //                   style: TextStyle(
              //                       color: GlobalVariables
              //                           .lightBlueColor,
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w400),
              //                 )
              //               ],
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   )
              //             ],
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // )
            ),
          );
        }));
  }

  Color _getColorForProblem(String problem) {
    switch (problem) {
      case 'AB':
        return Colors.red;
      case 'AT':
        return Colors.blue;
      case 'C':
        return Colors.green;
      case 'D':
        return Colors.orange;
      case 'DI':
        return Colors.purple;
      case 'ER':
        return Colors.cyan;
      case 'F':
        return Colors.yellow;
      case '#':
        return Colors.brown;
      case 'M':
        return Colors.pink;
      case 'MO1':
        return Colors.teal;
      case 'MO2':
        return Colors.grey;
      case 'MO3':
        return Colors.lime;
      case 'RS':
        return Colors.indigo;
      case 'TP':
        return Colors.amber;
      case 'EX':
        return Colors.deepPurple;
      case 'R':
        return Colors.deepOrange;
      case 'S':
        return Colors.lightBlue;
      case 'PF':
        return Colors.lightGreen;
      default:
        return Colors.black;
    }
  }
}

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = new Path();
    path.lineTo(
        0, size.height); //start path with this if you are making at bottom

    var firstStart = Offset(size.width / 5, size.height);
    //fist point of quadratic bezier curve
    var firstEnd = Offset(size.width / 2.25, size.height - 50.0);
    //second point of quadratic bezier curve
    path.quadraticBezierTo(
        firstStart.dx, firstStart.dy, firstEnd.dx, firstEnd.dy);

    var secondStart =
        Offset(size.width - (size.width / 3.24), size.height - 105);
    //third point of quadratic bezier curve
    var secondEnd = Offset(size.width, size.height - 10);
    //fourth point of quadratic bezier curve
    path.quadraticBezierTo(
        secondStart.dx, secondStart.dy, secondEnd.dx, secondEnd.dy);

    path.lineTo(
        size.width, 0); //end with this path if you are making wave at bottom
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false; //if new instance have different instance than old instance
    //then you must return true;
  }
}

// child: CustomPaint(
//   size: Size(WIDTH,(WIDTH*0.5733333333333334).toDouble()), //You can Replace [WIDTH] with your desired width for Custom Paint and height will be calculated automatically
//   painter: RPSCustomPainter(),
// ),

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0 = Paint()
      ..color = const Color.fromARGB(255, 243, 131, 33)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    Path path0 = Path();
    path0.moveTo(size.width * 0.3758333, size.height * 0.5770349);
    path0.quadraticBezierTo(size.width * 0.4297500, size.height * 0.5665698,
        size.width * 0.4401667, size.height * 0.5491279);
    path0.cubicTo(
        size.width * 0.4505833,
        size.height * 0.5491279,
        size.width * 0.4684167,
        size.height * 0.5145349,
        size.width * 0.4778333,
        size.height * 0.5061047);
    path0.quadraticBezierTo(size.width * 0.4926250, size.height * 0.4994186,
        size.width * 0.5183333, size.height * 0.4805233);

    canvas.drawPath(path0, paint0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
