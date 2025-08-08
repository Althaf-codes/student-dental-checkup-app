import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';

import 'package:student_dental_record_app/screen/AddNewRecord/add_patient_form_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/add_patient_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/add_school_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/patient_search_result_screen.dart';

class AddNewScreen extends StatefulWidget {
  const AddNewScreen({super.key});

  @override
  State<AddNewScreen> createState() => _AddNewScreenState();
}

class _AddNewScreenState extends State<AddNewScreen> {
  late TextEditingController _textEditingController;
  late Doctor _doctor;
  late ScrollController _scrollController;
  late ScrollController _searchScrollController;
  bool isSearched = false;
  @override
  void initState() {
    _textEditingController = TextEditingController();
    _scrollController = ScrollController();
    _searchScrollController = ScrollController();
    _doctor = Provider.of<DoctorProvider>(context, listen: false).doctor!;

    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    _scrollController.dispose();
    _searchScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: GlobalVariables.lightBlueColor,
          title: const Text(
            'Forms',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Container(
                    height: 70,
                    width: isSearched
                        ? MediaQuery.of(context).size.width * 0.75
                        : MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: _textEditingController,
                        decoration: InputDecoration(
                            // helperText: 'Search By Id',
                            label: const Text('Patient ID'),
                            hintText: 'Enter Patient ID',
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  color: GlobalVariables.lightBlueColor),
                              borderRadius: BorderRadius.circular(25),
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
                            suffixIcon: IconButton(
                                onPressed: () async {
                                  if (_textEditingController.text.isNotEmpty) {
                                    Provider.of<DoctorProvider>(context,
                                            listen: false)
                                        .findPatientById(
                                            id: int.parse(
                                                _textEditingController.text),
                                            context: context);

                                    setState(() {
                                      isSearched = true;
                                    });
                                  }
                                },
                                icon: const Icon(
                                  Icons.search_outlined,
                                  color: GlobalVariables.lightBlueColor,
                                ))),
                      ),
                    ),
                  ),
                  isSearched
                      ? Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: TextButton(
                              onPressed: () {
                                setState(() {
                                  isSearched = false;
                                });
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1),
                              )),
                        )
                      : const SizedBox.shrink()
                ],
              ),

              const SizedBox(
                height: 15,
              ),
              isSearched
                  ? Consumer<DoctorProvider>(
                      builder: (context, value, child) {
                        if (value.searchedPatient == null) {
                          return const CircularProgressIndicator.adaptive();
                        } else if (value.searchedPatient == Patient.empty) {
                          return const Center(
                            child: Text(
                              "No Records Found ",
                              style: TextStyle(color: Colors.black),
                            ),
                          );
                        }
                        List<Patient> patients = [value.searchedPatient!];
                        if (patients.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'No Records Found',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  ' Enter Correct Id or Create One',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          );
                        }
                        return ListView.builder(
                            shrinkWrap: true,
                            controller: _searchScrollController,
                            itemCount: patients.length,
                            itemBuilder: (context, index) {
                              Patient patient = patients[index];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  PatientSearchResultScreen(
                                                      patient: patient)));
                                    },
                                    style: ListTileStyle.list,
                                    leading: const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.person_2_outlined,
                                        color: Colors.white,
                                      ),
                                    ),
                                    trailing: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      PatientSearchResultScreen(
                                                          patient: patient)));
                                        },
                                        icon: Icon(Icons.edit),
                                        color: Colors.white,
                                      ),
                                    ),
                                    // contentPadding: const EdgeInsets.all(4),
                                    tileColor: GlobalVariables.lightBlueColor,
                                    title: Text(
                                      patient.name,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    subtitle: Text(patient.patientId.toString(),
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400))),
                              );
                            });
                      },
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _doctor.role == DoctorRole.superadmin.readableName
                            ? Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const AddSchoolScreen()));
                                    },
                                    child: Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border:
                                              Border.all(color: Colors.black),
                                          image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/add_school.png'),
                                            fit: BoxFit.cover,
                                          )),
                                    ),
                                  ),
                                  const Text(
                                    'Add School',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              )
                            : const SizedBox.shrink(),
                        _doctor.role == DoctorRole.superadmin.readableName ||
                                _doctor.role ==
                                    DoctorRole.formFiller.readableName
                            ? GestureDetector(
                                onTap: () {
                                  if (_doctor.role ==
                                      DoctorRole.superadmin.readableName) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const AddPatientScreen()));
                                  } else if (_doctor.role ==
                                      DoctorRole.formFiller.readableName) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const AddPatientFormDetailsScreen()));
                                  }

                                  // else if (_doctor.role ==
                                  //     DoctorRole.historyChecker.readableName) {
                                  //   Navigator.push(
                                  //       context,
                                  //       MaterialPageRoute(
                                  //           builder: (context) =>
                                  //               const AddPatientDentalHistoryDetailScreen(patient: ,)));
                                  // } else if (_doctor.role ==
                                  //     DoctorRole.dentalChecker.readableName) {
                                  //   Navigator.push(
                                  //       context,
                                  //       MaterialPageRoute(
                                  //           builder: (context) =>
                                  //               const AddPatientDentalCheckupDetailsScreen()));
                                  // }
                                },
                                child: Column(
                                  children: [
                                    Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border:
                                              Border.all(color: Colors.black),
                                          image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/add_user.png'),
                                            fit: BoxFit.cover,
                                          )),
                                    ),
                                    const Text(
                                      'Add Patient',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500),
                                    )
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                      ],
                    )

              // Padding(
              //   padding: EdgeInsets.all(8.0),
              //   child: Container(
              //     height: 40,
              //     width: MediaQuery.of(context).size.width * 0.9,
              //     // isTapped
              //     //     ? MediaQuery.of(context).size.width * 0.75
              //     // :

              //     // padding: EdgeInsets.only(bottom: 8),
              //     decoration: BoxDecoration(
              //         color: Colors.blue[200],
              //         borderRadius: BorderRadius.all(Radius.circular(12))),
              //     child: TextField(
              //       // showCursor: true,
              //       style: TextStyle(
              //         color: Colors.white,
              //       ),
              //       onTap: () {
              //         setState(() {
              //           isTapped = true;
              //         });
              //       },
              //       textAlign: isTapped ? TextAlign.start : TextAlign.center,
              //       textAlignVertical: TextAlignVertical.top,
              //       controller: _textEditingController,
              //       decoration: InputDecoration(
              //           contentPadding: EdgeInsets.all(10),
              //           border: InputBorder.none,
              //           focusColor: Colors.transparent,
              //           alignLabelWithHint: true,
              //           hintText: 'Search',
              //           hintStyle: TextStyle(
              //               color: Colors.black,
              //               fontSize: 15,
              //               fontWeight: FontWeight.w500),
              //           suffixIcon: isTapped
              //               ? IconButton(
              //                   onPressed: () {},
              //                   icon: const Icon(
              //                     Icons.close,
              //                     color: Colors.black,
              //                     size: 15,
              //                   ),
              //                 )
              //               : SizedBox.shrink(),
              //           prefixIcon: Icon(
              //             Icons.search,
              //             size: 14,
              //             color: Colors.grey,
              //           )),
              //     ),
              //   ),
              // ),
            ],
          ),
        ));
  }
}
