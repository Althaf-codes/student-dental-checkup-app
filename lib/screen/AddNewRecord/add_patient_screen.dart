import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/choicechip_widget.dart';
import 'package:student_dental_record_app/widgets/my_textfield.dart';
import 'package:student_dental_record_app/widgets/snackbar.dart';

class AddPatientScreen extends StatefulWidget {
  const AddPatientScreen({super.key});

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  late ScrollController _scrollController;
  late TextEditingController _patientIdController;
  late TextEditingController _patientPhoneNoController;
  late TextEditingController _patientNameController;
  late TextEditingController _patientSummaryController;
  late TextEditingController _patientAgeController;
  late TextEditingController _patientHeightController;
  late TextEditingController _patientWeightController;
  late TextEditingController _patientHabitController;
  late TextEditingController _patientMedicalHistoryController;
  late TextEditingController _patientDateController;
  final formGlobalKey = GlobalKey<FormState>();
  List<School> _recentSchools = [];
  School? _selectedSchool;

  final List<String> _gender = ['Male', 'Female'];
  String? _selectedGender;

  final List<bool> _visitedDentistBefore = [true, false];
  bool? _hasVisitedDentistBefore;

  final List<bool> _isAdultValues = [true, false];
  bool? _isAdult;

  final List<String> _noOfBrushingTimes = ['Once', 'Twice', 'Thrice'];
  String? _selectedBrushingTimes;

  final List<String> _brushingMaterials = [
    'Tooth Paste',
    'Tooth Powder',
    'Brick Powder',
    'Ash'
  ];
  String? _selectedBrushingMaterial;

  final List<String> _habits = [
    'Thumb Sucking',
    'Tongue Thrusting',
    'Mouth Breathing',
    'Lip Smacking'
  ];
  final List<String> _selectedHabits = [];

  final List<String> _medicalHistory = ['JDM', 'Thyroid', 'Epilepsy'];
  final List<String> _selectedMedicalHistory = [];
  bool isEverthingCrct = false;

  @override
  void initState() {
    _scrollController = ScrollController();
    _patientIdController = TextEditingController();
    _patientPhoneNoController = TextEditingController();
    _patientNameController = TextEditingController();
    _patientSummaryController = TextEditingController();
    _patientAgeController = TextEditingController();
    _patientHeightController = TextEditingController();
    _patientWeightController = TextEditingController();
    _patientHabitController = TextEditingController();
    _patientMedicalHistoryController = TextEditingController();
    _patientDateController = TextEditingController();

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
    _patientSummaryController.dispose();
    _patientAgeController.dispose();
    _patientHeightController.dispose();
    _patientWeightController.dispose();
    _patientHabitController.dispose();
    _patientMedicalHistoryController.dispose();
    _patientDateController.dispose();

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
            child: Column(
              children: [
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
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Has Visited Dentist Before?',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _visitedDentistBefore.map((val) {
                    final isSelected = _hasVisitedDentistBefore == val;
                    return RadioListTile<bool>(
                        value: val,
                        groupValue: _hasVisitedDentistBefore,
                        title: Text(
                          val ? 'Yes' : 'No',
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
                            _hasVisitedDentistBefore = newVal!;
                          });
                        });
                  }).toList(),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Has More Than 20 teeth?',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _isAdultValues.map((val) {
                    final isSelected = _isAdult == val;
                    return RadioListTile<bool>(
                        value: val,
                        groupValue: _isAdult,
                        title: Text(
                          val ? 'Yes' : 'No',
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
                            _isAdult = newVal!;
                          });
                        });
                  }).toList(),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'How Many Times You Brush In A Day?',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _noOfBrushingTimes.map((val) {
                    final isSelected = _selectedBrushingTimes == val;
                    return RadioListTile<String>(
                        value: val,
                        groupValue: _selectedBrushingTimes,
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
                            _selectedBrushingTimes = newVal;
                          });
                        });
                  }).toList(),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'You Brush With?',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _brushingMaterials.map((val) {
                    final isSelected = _selectedBrushingMaterial == val;
                    return RadioListTile<String>(
                        value: val,
                        groupValue: _selectedBrushingMaterial,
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
                            _selectedBrushingMaterial = newVal;
                          });
                        });
                  }).toList(),
                ),
                customChoiceChip(
                    title: 'Select Habits',
                    arr: _habits,
                    selectedArr: _selectedHabits,
                    ontap: (String hobby) {
                      if (!_selectedHabits.contains(hobby)) {
                        if (_selectedHabits.length < _habits.length + 1) {
                          _selectedHabits.add(hobby);
                          setState(() {});
                          print(_selectedHabits);
                        }
                      } else {
                        _selectedHabits
                            .removeWhere((element) => element == hobby);
                        setState(() {});
                        print(_selectedHabits);
                      }
                    }),
                myTextField(
                    controller: _patientHabitController,
                    label: 'Other Habits',
                    hintText: 'Enter Habits',
                    prefixIcon: Icons.cached_outlined,
                    validator: (val) {
                      if (val!.isEmpty && _selectedHabits.isEmpty) {
                        return 'This field is Required';
                      } else {
                        return null;
                      }
                    }),
                customChoiceChip(
                    title: 'Select Medical History',
                    arr: _medicalHistory,
                    selectedArr: _selectedMedicalHistory,
                    ontap: (String selectedField) {
                      if (!_selectedMedicalHistory.contains(selectedField)) {
                        if (_selectedMedicalHistory.length <
                            _selectedMedicalHistory.length + 1) {
                          _selectedMedicalHistory.add(selectedField);
                          setState(() {});
                          print(_selectedMedicalHistory);
                        }
                      } else {
                        _selectedMedicalHistory
                            .removeWhere((element) => element == selectedField);
                        setState(() {});
                        print(_selectedMedicalHistory);
                      }
                    }),
                myTextField(
                    controller: _patientMedicalHistoryController,
                    label: 'Other Medical History',
                    hintText: 'Enter Medical History',
                    prefixIcon: Icons.personal_injury_outlined,
                    validator: (val) {
                      if (val!.isEmpty && _selectedMedicalHistory.isEmpty) {
                        return 'This field is Required';
                      } else {
                        return null;
                      }
                    }),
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
                          if (_patientHabitController.text.isNotEmpty) {
                            _selectedHabits.add(_patientHabitController.text);
                          }

                          if (_patientMedicalHistoryController
                              .text.isNotEmpty) {
                            _selectedMedicalHistory
                                .add(_patientMedicalHistoryController.text);
                          }

                          if (_selectedSchool!.id.isEmpty) {
                            showSnackBar(context, 'Select School');
                          } else if (_selectedGender == null) {
                            showSnackBar(context, 'Select Gender');
                          } else if (_selectedBrushingMaterial == null) {
                            showSnackBar(context, 'Select brushing Material');
                          } else if (_selectedBrushingTimes == null) {
                            showSnackBar(context, 'Select brushing times ');
                          }
                          //  else if (_selectedHabits.isEmpty) {
                          //   showSnackBar(
                          //       context, 'Select habits or mention nil');
                          // } else if (_selectedMedicalHistory.isEmpty) {
                          //   showSnackBar(context,
                          //       'Select medical history or mention nil');
                          // }
                          else if (_hasVisitedDentistBefore == null) {
                            showSnackBar(
                                context, 'Select has Visited Dentist Before');
                          } else if (_isAdult == null) {
                            showSnackBar(context,
                                'Select if they Have More Than 20 teeth? ');
                          } else {
                            setState(() {
                              isEverthingCrct = true;
                            });
                          }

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
                              height: int.parse(_patientHeightController.text),
                              weight: int.parse(_patientWeightController.text),
                              hasVisitedDentist: _hasVisitedDentistBefore,
                              noOfBrushingTimes: _selectedBrushingTimes!,
                              brushingWith: _selectedBrushingMaterial!,
                              habits: _selectedHabits,
                              medicalHistory: _selectedMedicalHistory,
                              summary: _patientSummaryController.text,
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
                              hasDentalHistoryFilled: true,
                              hasDentalCheckupDone: true,
                              isAdult: _isAdult!);

                          isEverthingCrct
                              ? print(
                                  'The patient is ${patient.name}, ${patient.habits!.length}')
                              : print('Something wrong');

                          isEverthingCrct
                              ? Provider.of<DoctorProvider>(context,
                                      listen: false)
                                  .createPatient(
                                      patient: patient, context: context)
                                  .then((val) {
                                  if (val) {
                                    Navigator.pop(context);
                                  }
                                })
                              : showSnackBar(
                                  context, 'All fields are mandatory');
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
              ],
            ),
          )),
    );
  }
}
