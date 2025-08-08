import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';

Widget myTextField(
    {required TextEditingController controller,
    required String label,
    required String hintText,
    required IconData prefixIcon,
    required String? Function(String?) validator,
    bool enabled = true,
    String? helper,
    int maxlines = 1}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextFormField(
      enabled: enabled,
      controller: controller,
      maxLines: maxlines,
      decoration: InputDecoration(
          helperText: helper,
          label: Text(label),
          hintText: hintText,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: GlobalVariables.lightBlueColor),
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
          prefixIcon: IconButton(
              onPressed: () {},
              icon: Icon(
                prefixIcon,
                color: GlobalVariables.lightBlueColor,
              ))),
      validator: validator,
    ),
  );
}
