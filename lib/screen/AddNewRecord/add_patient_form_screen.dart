import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/my_textfield.dart';

class AddPatientFormDetailsScreen extends StatefulWidget {
  const AddPatientFormDetailsScreen({super.key});

  @override
  State<AddPatientFormDetailsScreen> createState() =>
      _AddPatientFormDetailsScreenState();
}

class _AddPatientFormDetailsScreenState
    extends State<AddPatientFormDetailsScreen> {
  late ScrollController _scrollController;
  late TextEditingController _patientIdController;
  late TextEditingController _patientPhoneNoController;
  late TextEditingController _patientNameController;
  late TextEditingController _patientAgeController;
  late TextEditingController _patientHeightController;
  late TextEditingController _patientWeightController;

  final formGlobalKey = GlobalKey<FormState>();
  List<School> _recentSchools = [];
  School? _selectedSchool;

  final List<String> _gender = ['Male', 'Female'];
  String? _selectedGender;

  @override
  void initState() {
    _scrollController = ScrollController();
    _patientIdController = TextEditingController();
    _patientPhoneNoController = TextEditingController();
    _patientNameController = TextEditingController();
    _patientAgeController = TextEditingController();
    _patientHeightController = TextEditingController();
    _patientWeightController = TextEditingController();

    loadSchools();
    super.initState();
  }

  void loadSchools() async {
    List<School> schools =
        await Provider.of<DoctorProvider>(context, listen: false)
            .getRecentlyAddedSchool(context: context);
    setState(() {
      _recentSchools = schools;
      // _selectedSchool = schools.isNotEmpty ? schools.first : null;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _patientIdController.dispose();
    _patientPhoneNoController.dispose();
    _patientNameController.dispose();
    _patientAgeController.dispose();
    _patientHeightController.dispose();
    _patientWeightController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: GlobalVariables.lightBlueColor,
          title: const Text(
            'Add Patient',
            style: TextStyle(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
          ),
          leading: BackButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
            controller: _scrollController,
            child: Form(
                key: formGlobalKey,
                child: Column(children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Select School :',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  if (_recentSchools.isNotEmpty)
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.9,
                        child: DropdownButtonFormField<School>(
                            decoration: InputDecoration(
                              labelStyle: TextStyle(color: Colors.black),
                              isDense: true,
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              filled: true,
                              fillColor: GlobalVariables.lightBlueColor,
                            ),
                            validator: (value) =>
                                value == null ? "Select a School" : null,
                            dropdownColor: GlobalVariables.lightBlueColor,
                            elevation: 70,
                            style: const TextStyle(color: Colors.black),
                            value: _selectedSchool,
                            items: _recentSchools
                                .map<DropdownMenuItem<School>>((School school) {
                              return DropdownMenuItem<School>(
                                  value: school, child: Text(school.name));
                            }).toList(),
                            onChanged: (School? newSchool) {
                              setState(() {
                                _selectedSchool = newSchool;
                              });
                            }),
                      ),
                    ),
                  myTextField(
                      controller: _patientIdController,
                      label: 'Patient ID',
                      hintText: "Enter Patient ID",
                      prefixIcon: Icons.pin,
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'Thsi field is Required';
                        } else {
                          return null;
                        }
                      }),
                  myTextField(
                      controller: _patientNameController,
                      label: 'Patient Name',
                      hintText: "Enter Patient Name",
                      prefixIcon: Icons.person_outline_outlined,
                      validator: (val) {
                        if (val!.isEmpty || val.length < 3) {
                          return 'This field must contain 3 character';
                        } else {
                          return null;
                        }
                      }),
                  myTextField(
                      controller: _patientPhoneNoController,
                      label: 'Patient PhoneNo',
                      hintText: "Enter Patient PhoneNo",
                      prefixIcon: Icons.phone_outlined,
                      validator: (val) {
                        if (val!.isEmpty || val.length != 10) {
                          return 'Invalid phone number ';
                        } else {
                          return null;
                        }
                      }),
                  myTextField(
                      controller: _patientAgeController,
                      label: 'Patient Age',
                      hintText: "Enter Patient Age",
                      prefixIcon: Icons.date_range_outlined,
                      validator: (val) {
                        if (val!.isEmpty) {
                          return 'This field is Required';
                        } else {
                          return null;
                        }
                      }),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: myTextField(
                            helper: 'Height In CM',
                            controller: _patientHeightController,
                            label: 'Height',
                            hintText: " Enter Height",
                            prefixIcon: Icons.height_outlined,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'This field is Required';
                              } else {
                                return null;
                              }
                            }),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: myTextField(
                            helper: 'Weight In KG',
                            controller: _patientWeightController,
                            label: 'Weight',
                            hintText: "Enter Weight",
                            prefixIcon: Icons.scale,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'This field is Required';
                              } else {
                                return null;
                              }
                            }),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Select Gender',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _gender.map((val) {
                      final isSelected = _selectedGender == val;
                      return RadioListTile<String>(
                          value: val,
                          groupValue: _selectedGender,
                          title: Text(
                            val,
                            style: TextStyle(
                                color: isSelected
                                    ? GlobalVariables.lightBlueColor
                                    : Colors.grey),
                          ),
                          activeColor: isSelected
                              ? GlobalVariables.lightBlueColor
                              : Colors.grey,
                          onChanged: (newVal) {
                            setState(() {
                              _selectedGender = newVal;
                            });
                          });
                    }).toList(),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Builder(builder: (context) {
                    return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: GlobalVariables.blueColor),
                        onPressed: () async {
                          if (formGlobalKey.currentState!.validate()) {
                            formGlobalKey.currentState!.save();

                            Patient patient = Patient(
                                schoolId: _selectedSchool!.id,
                                schoolName: _selectedSchool!.name,
                                patientId: int.parse(_patientIdController.text),
                                name: _patientNameController.text,
                                patientPhoneNo:
                                    int.parse(_patientPhoneNoController.text),
                                date: DateTime.now(),
                                age: int.parse(_patientAgeController.text),
                                gender: _selectedGender!,
                                height:
                                    int.parse(_patientHeightController.text),
                                weight:
                                    int.parse(_patientWeightController.text),
                                hasVisitedDentist: null,
                                noOfBrushingTimes: null,
                                brushingWith: null,
                                habits: null,
                                medicalHistory: null,
                                summary: null,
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
                                hasFormFilled: true,
                                hasDentalHistoryFilled: false,
                                hasDentalCheckupDone: false,
                                isAdult: null);

                            Provider.of<DoctorProvider>(context, listen: false)
                                .createPatient(
                                    patient: patient, context: context)
                                .then((val) {
                              if (val) {
                                Navigator.pop(context);
                              }
                            });
                          }
                        },
                        child: const Text(
                          "Submit",
                          style: TextStyle(color: Colors.white),
                        ));
                  }),
                  const SizedBox(
                    height: 300,
                  ),
                ]))));
  }
}
