import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/model/doctor_model.dart';
import 'package:student_dental_record_app/model/school_model.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/my_textfield.dart';
import 'package:uuid/uuid.dart';

class AddSchoolScreen extends StatefulWidget {
  const AddSchoolScreen({super.key});

  @override
  State<AddSchoolScreen> createState() => _AddSchoolScreenState();
}

class _AddSchoolScreenState extends State<AddSchoolScreen> {
  late ScrollController _scrollController;
  late TextEditingController _idController;
  late TextEditingController _nameController;
  late TextEditingController _areaController;
  late TextEditingController _addressController;
  late TextEditingController _phoneNumberController;
  final formGlobalKey = GlobalKey<FormState>();

  @override
  void initState() {
    _scrollController = ScrollController();
    _idController = TextEditingController();
    const uuid = Uuid();
    _idController.text = uuid.v1();
    _nameController = TextEditingController();
    _areaController = TextEditingController();
    _addressController = TextEditingController();
    _phoneNumberController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _idController.dispose();
    _nameController.dispose();
    _addressController.dispose();
    _areaController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GlobalVariables.lightBlueColor,
        title: const Text(
          'Add School',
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
                myTextField(
                    controller: _idController,
                    hintText: 'Enter School ID',
                    label: 'School ID',
                    prefixIcon: Icons.perm_identity_outlined,
                    enabled: false,
                    validator: (val) {
                      if (val!.isEmpty) {
                        return 'School Id is Required';
                      } else {
                        return null;
                      }
                    }),
                myTextField(
                    controller: _nameController,
                    hintText: 'Enter School Name',
                    label: 'School Name',
                    prefixIcon: Icons.apartment_outlined,
                    validator: (val) {
                      if (val!.isEmpty || val.length < 5) {
                        return 'School Id must contain atleast 5 characters';
                      } else {
                        return null;
                      }
                    }),
                myTextField(
                    controller: _areaController,
                    hintText: 'Enter School Region',
                    label: 'School region',
                    prefixIcon: Icons.location_searching,
                    validator: (val) {
                      if (val!.isEmpty || val.length < 4) {
                        return 'School region must contain atleast 4 characters';
                      } else {
                        return null;
                      }
                    }),
                myTextField(
                    controller: _addressController,
                    hintText: 'Enter School Address',
                    label: 'School Address',
                    prefixIcon: Icons.pin_drop_outlined,
                    validator: (val) {
                      if (val!.isEmpty || val.length < 5) {
                        return 'School address must contain atleast 5 characters';
                      } else {
                        return null;
                      }
                    }),
                myTextField(
                    controller: _phoneNumberController,
                    hintText: 'Enter School PhoneNo',
                    label: 'School PhoneNo',
                    prefixIcon: Icons.phone_outlined,
                    validator: (val) {
                      if (val!.isEmpty || val.length != 10) {
                        return 'School PhoneNo must contain 10 characters';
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
                          backgroundColor: GlobalVariables.lightBlueColor),
                      onPressed: () async {
                        if (formGlobalKey.currentState!.validate()) {
                          formGlobalKey.currentState!.save();
                          School school = School(
                              id: _idController.text,
                              name: _nameController.text,
                              phoneNumber:
                                  int.parse(_phoneNumberController.text),
                              address: _addressController.text,
                              region: _areaController.text,
                              totalStudentsCount: 0);
                          Provider.of<DoctorProvider>(context, listen: false)
                              .createSchool(newSchool: school, context: context)
                              .then((val) => Navigator.pop(context));
                        }
                      },
                      child: const Text(
                        "Submit",
                        style: TextStyle(color: Colors.white),
                      ));
                }),
              ],
            ),
          )),
    );
  }
}
