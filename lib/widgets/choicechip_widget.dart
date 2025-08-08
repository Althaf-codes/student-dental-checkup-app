import 'package:flutter/material.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';

Widget customChoiceChip(
    {required String title,
    required List<String> arr,
    required List<String> selectedArr,
    required Function ontap}) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: const TextStyle(
                color: Colors.black, fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      Wrap(
        children: arr.map(
          (hobby) {
            bool isSelected = false;
            if (selectedArr.contains(hobby)) {
              isSelected = true;
            }
            return GestureDetector(
              onTap: () => ontap(hobby),
              child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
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
    ],
  );
}

Widget customChoiceChipForDentalFormula(
    {required String title,
    required List<String> arr,
    required List<String> selectedArr,
    required Function ontap}) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: const TextStyle(
                color: Colors.black, fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      Wrap(
        children: arr.map(
          (hobby) {
            bool isSelected = false;
            if (selectedArr.contains(hobby)) {
              isSelected = true;
            }
            return GestureDetector(
              onTap: () => ontap(hobby),
              child: Container(
                  // height: 45,
                  // width: 45,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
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
                          fontSize: 14),
                    ),
                  )),
            );
          },
        ).toList(),
      ),
    ],
  );
}
