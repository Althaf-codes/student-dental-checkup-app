import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/add_patient_dental_history.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/tooth_screen.dart';
import 'package:student_dental_record_app/widgets/vertical_text.dart';

class PatientSearchResultScreen extends StatefulWidget {
  final Patient patient;
  const PatientSearchResultScreen({super.key, required this.patient});

  @override
  State<PatientSearchResultScreen> createState() =>
      _PatientSearchResultScreenState();
}

class _PatientSearchResultScreenState extends State<PatientSearchResultScreen> {
  late ScrollController _scrollController;

  late Doctor _doctor;
  @override
  void initState() {
    _scrollController = ScrollController();

    _doctor = Provider.of<DoctorProvider>(context, listen: false).doctor!;
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GlobalVariables.lightBlueColor,
        leading: BackButton(
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Patient Details',
          style: TextStyle(
              color: Colors.white, fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ),
      body: Consumer<DoctorProvider>(builder: (context, value, child) {
        Patient patient = value.searchedPatient!;
        return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border:
                            Border.all(color: GlobalVariables.lightBlueColor)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                color: GlobalVariables.lightBlueColor,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8))),
                            child: const Text(
                              'Patient Details',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        verticalText(
                            title: 'Patient Id',
                            subTitle: patient.patientId.toString()),
                        verticalText(
                            title: 'School Name', subTitle: patient.schoolName),
                        verticalText(
                            title: 'Patient Name', subTitle: patient.name),
                        verticalText(
                            title: 'Patient Phone.No',
                            subTitle:
                                '+91-${patient.patientPhoneNo.toString()}'),
                        verticalText(
                            title: 'Date Created',
                            subTitle: patient.date.toString()),
                        verticalText(
                            title: 'Age', subTitle: patient.age.toString()),
                        verticalText(
                            title: 'Height',
                            subTitle: patient.height.toString()),
                        verticalText(
                            title: 'Weight',
                            subTitle: patient.weight.toString()),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 8, right: 9, bottom: 8),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border:
                            Border.all(color: GlobalVariables.lightBlueColor)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                color: GlobalVariables.lightBlueColor,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8))),
                            child: const Text(
                              'Dental History',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              'Status : ${widget.patient.hasDentalHistoryFilled ? 'DONE' : 'PENDING'}',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                            _doctor.role ==
                                        DoctorRole
                                            .historyChecker.readableName ||
                                    _doctor.role ==
                                        DoctorRole.superadmin.readableName
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    AddPatientDentalHistoryDetailScreen(
                                                        patient: patient)));
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            color:
                                                GlobalVariables.lightBlueColor,
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: const Text(
                                          'Edit',
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        verticalText(
                            title: 'Have You Visited Dentist Before?',
                            subTitle: patient.hasVisitedDentist.toString()),
                        verticalText(
                            title: 'How Many Times You Brush With? ',
                            subTitle: patient.noOfBrushingTimes.toString()),
                        verticalText(
                            title: 'You Brush With',
                            subTitle: patient.brushingWith.toString()),
                        // if (widget.patient.habits != null)
                        //   ...widget.patient.habits!
                        //       .map((habit) => Text(''))
                        //       .toList(),
                        verticalText(
                            title: 'Habits',
                            subTitle: patient.habits == null
                                ? '---'
                                : patient.habits!.join(', ')),
                        verticalText(
                            title: 'Medical History',
                            subTitle: patient.medicalHistory == null
                                ? '---'
                                : patient.medicalHistory!.join(', ')),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border:
                            Border.all(color: GlobalVariables.lightBlueColor)),
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                color: GlobalVariables.lightBlueColor,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8))),
                            child: const Text(
                              'Dental Details ',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              'Status : ${widget.patient.hasDentalCheckupDone ? 'DONE' : 'PENDING'}',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                            _doctor.role ==
                                        DoctorRole.dentalChecker.readableName ||
                                    _doctor.role ==
                                        DoctorRole.superadmin.readableName
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ToothScreen(
                                                      hasDone: patient
                                                          .hasDentalCheckupDone,
                                                      isChild:
                                                          !patient.isAdult!,
                                                    )));
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            color:
                                                GlobalVariables.lightBlueColor,
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: const Text(
                                          'View',
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: Container(
                //     padding:
                //         const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                //     width: MediaQuery.of(context).size.width * 0.9,
                //     decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(14),
                //         border:
                //             Border.all(color: GlobalVariables.lightBlueColor)),
                //     child: Column(
                //       children: [
                //         Align(
                //           alignment: Alignment.topCenter,
                //           child: Container(
                //             padding: const EdgeInsets.all(4),
                //             decoration: const BoxDecoration(
                //                 color: GlobalVariables.lightBlueColor,
                //                 borderRadius: BorderRadius.only(
                //                     bottomLeft: Radius.circular(8),
                //                     bottomRight: Radius.circular(8))),
                //             child: const Text(
                //               'Dental Summary',
                //               style: TextStyle(
                //                   color: Colors.black,
                //                   fontSize: 15,
                //                   fontWeight: FontWeight.w500),
                //             ),
                //           ),
                //         ),
                //         const SizedBox(
                //           height: 10,
                //         ),
                //         Text(
                //           patient.summary.toString(),
                //           style: const TextStyle(
                //               color: Colors.black,
                //               fontSize: 13,
                //               fontWeight: FontWeight.w400),
                //         )
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ));
      }),
    );
  }
}
