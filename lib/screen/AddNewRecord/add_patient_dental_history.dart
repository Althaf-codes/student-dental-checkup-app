import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/patient_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/my_textfield.dart';
import 'package:student_dental_record_app/widgets/snackbar.dart';

class AddPatientDentalHistoryDetailScreen extends StatefulWidget {
  final Patient patient;
  const AddPatientDentalHistoryDetailScreen({super.key, required this.patient});

  @override
  State<AddPatientDentalHistoryDetailScreen> createState() =>
      _AddPatientDentalHistoryDetailScreenState();
}

class _AddPatientDentalHistoryDetailScreenState
    extends State<AddPatientDentalHistoryDetailScreen> {
  late ScrollController _scrollController;
  late TextEditingController _patientHabitController;
  late TextEditingController _patientMedicalHistoryController;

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
  List<String> _selectedHabits = [];

  final List<String> _medicalHistory = ['JDM', 'Thyroid', 'Epilepsy'];
  List<String> _selectedMedicalHistory = [];
  bool isEverthingCrct = false;

  @override
  void initState() {
    _scrollController = ScrollController();
    _patientHabitController = TextEditingController();
    _patientMedicalHistoryController = TextEditingController();
    _isAdult = widget.patient.isAdult;
    _hasVisitedDentistBefore = widget.patient.hasVisitedDentist;
    _selectedBrushingTimes = widget.patient.noOfBrushingTimes;
    _selectedBrushingMaterial = widget.patient.brushingWith;
    _selectedHabits = widget.patient.habits ?? [];
    _selectedMedicalHistory = widget.patient.medicalHistory ?? [];

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _patientHabitController.dispose();
    _patientMedicalHistoryController.dispose();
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
        child: Column(
          children: [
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
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Select Habits',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Wrap(
              children: _habits.map(
                (hobby) {
                  bool isSelected = false;
                  if (_selectedHabits.contains(hobby)) {
                    isSelected = true;
                  }
                  return GestureDetector(
                    onTap: () {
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
                    },
                    child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 4),
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 12),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                  color: isSelected
                                      ? GlobalVariables.lightBlueColor
                                      : Colors.grey,
                                  width: 2)),
                          child: Text(
                            hobby,
                            style: TextStyle(
                                color: isSelected
                                    ? GlobalVariables.lightBlueColor
                                    : Colors.grey,
                                fontSize: 12),
                          ),
                        )),
                  );
                },
              ).toList(),
            ),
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
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Select Medical History',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Wrap(
              children: _medicalHistory.map(
                (hobby) {
                  bool isSelected = false;
                  if (_selectedMedicalHistory.contains(hobby)) {
                    isSelected = true;
                  }
                  return GestureDetector(
                    onTap: () {
                      if (!_selectedMedicalHistory.contains(hobby)) {
                        if (_selectedMedicalHistory.length <
                            _selectedMedicalHistory.length + 1) {
                          _selectedMedicalHistory.add(hobby);
                          setState(() {});
                          print(_selectedMedicalHistory);
                        }
                      } else {
                        _selectedMedicalHistory
                            .removeWhere((element) => element == hobby);
                        setState(() {});
                        print(_selectedMedicalHistory);
                      }
                    },
                    child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 4),
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 12),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                  color: isSelected
                                      ? GlobalVariables.lightBlueColor
                                      : Colors.grey,
                                  width: 2)),
                          child: Text(
                            hobby,
                            style: TextStyle(
                                color: isSelected
                                    ? GlobalVariables.lightBlueColor
                                    : Colors.grey,
                                fontSize: 12),
                          ),
                        )),
                  );
                },
              ).toList(),
            ),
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
            Builder(builder: (context) {
              return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: GlobalVariables.blueColor),
                  onPressed: () async {
                    if (_patientHabitController.text.isNotEmpty) {
                      _selectedHabits.add(_patientHabitController.text);
                    }
                    // if (_selectedHabits.contains('nil')) {
                    //   _selectedHabits.remove('nil');
                    // }

                    if (_patientMedicalHistoryController.text.isNotEmpty) {
                      _selectedMedicalHistory
                          .add(_patientMedicalHistoryController.text);
                    }

                    if (_selectedBrushingMaterial == null) {
                      showSnackBar(context, 'Select brushing Material');
                    } else if (_selectedBrushingTimes == null) {
                      showSnackBar(context, 'Select brushing times ');
                    }
                    // else if (_selectedHabits.isEmpty) {
                    //   showSnackBar(context, 'Select habits or mention nil');
                    // } else if (_selectedMedicalHistory.isEmpty) {
                    //   showSnackBar(
                    //       context, 'Select medical history or mention nil');
                    // }
                    else if (_isAdult == null) {
                      showSnackBar(
                          context, 'Select if they Have More Than 20 teeth? ');
                    } else {
                      setState(() {
                        isEverthingCrct = true;
                      });
                    }

                    Patient patient = Patient(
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
                        hasVisitedDentist: _hasVisitedDentistBefore,
                        noOfBrushingTimes: _selectedBrushingTimes!,
                        brushingWith: _selectedBrushingMaterial!,
                        habits: _selectedHabits,
                        medicalHistory: _selectedMedicalHistory,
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
                        hasFormFilled: widget.patient.hasFormFilled,
                        hasDentalHistoryFilled: true,
                        hasDentalCheckupDone: false,
                        isAdult: _isAdult!);

                    isEverthingCrct
                        ? print(
                            'The patient is ${patient.name}, ${patient.habits!.length}')
                        : print('Something wrong');

                    isEverthingCrct
                        ? Provider.of<DoctorProvider>(context, listen: false)
                            .updatePatient(patient: patient, context: context)
                            .then((val) {
                            if (val) {
                              Navigator.pop(context);
                            }
                          })
                        : showSnackBar(context, 'All fields are mandatory');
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
      ),
    );
  }
}
