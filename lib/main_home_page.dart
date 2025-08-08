import 'package:flutter/material.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/screen/Account/account_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/add_new_screen.dart';
import 'package:student_dental_record_app/screen/home/home_screen.dart';
import 'package:student_dental_record_app/widgets/drawer.dart';

class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _currentIndex = 0;
  bool isFab = false;
  bool isBottom = true;
  List<Widget> _screens = [HomeScreen(), AccountScreen()];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: isFab ? const AddNewScreen() : _screens[_currentIndex],
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          backgroundColor: GlobalVariables.lightBlueColor,
          shape: CircleBorder(),
          onPressed: () {
            setState(() {
              isFab = true;
            });
          },
          child: Icon(
            Icons.add,
            color: isFab ? Colors.white : Colors.black,
            size: 25,
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          height: 55,
          color: GlobalVariables.lightBlueColor,
          shape: const CircularNotchedRectangle(),
          notchMargin: 6,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isFab = false;
                    _currentIndex = 0;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.home_outlined,
                        color: _currentIndex == 0 && !isFab
                            ? Colors.white
                            : Colors.black,
                      ),
                      Text(
                        'Home',
                        style: TextStyle(
                            color: _currentIndex == 0 && !isFab
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 12),
                      )
                    ],
                  ),
                ),
              ),
              const Spacer(),
              const SizedBox(
                width: 20,
              ),
              const SizedBox(
                width: 20,
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isFab = false;
                    _currentIndex = 1;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.account_circle_outlined,
                        color: _currentIndex == 1 && !isFab
                            ? Colors.white
                            : Colors.black,
                      ),
                      Text(
                        'Account',
                        style: TextStyle(
                            color: _currentIndex == 1 && !isFab
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 12),
                      )
                    ],
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ));
  }
}

// bottomNavigationBar:
        //BottomAppBar(
        //elevation: 40,
        // type: BottomNavigationBarType.fixed,
        // currentIndex: _currentIndex,
        // selectedItemColor: GlobalVariables.lightBlueColor,
        // selectedLabelStyle: const TextStyle(
        //     color: GlobalVariables.lightBlueColor,
        //     fontSize: 12,
        //     fontWeight: FontWeight.w500),
        // unselectedLabelStyle: const TextStyle(
        //     color: Colors.black, fontSize: 11, fontWeight: FontWeight.w400),
        // onTap: (int index) {
        //   setState(() {
        //     _currentIndex = index;
        //   });
        // },
        // child: Row(children: [

        //     BottomNavigationBarItem(
        //       label: 'Home',
        //       icon: Icon(
        //         Icons.home_outlined,
        //         size: 20,
        //       ),
        //     ),
        //     BottomNavigationBarItem(
        //         label: 'Account',
        //         icon: Icon(Icons.account_circle_outlined, size: 20))
        //   ]))
        // )





// List<Widget> screens = [HomeScreen(), AccountScreen()];
// return Scaffold(
//   resizeToAvoidBottomInset: false,
//   body: isFab
//       ? AddNewSchoolScreen() /*StickerScreen()*/
//       : screens[_currentIndex],
//   floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//   floatingActionButton: isFab
//       ? FloatingActionButton.extended(
//           heroTag: 'MainFAB',
//           onPressed: () {
//             if (isFab == true) return;
//             if (isFab == false) {
//               setState(() {
//                 isFab = true;
//               });
//             }
//           },
//           tooltip: 'AddSchool',
//           icon: const Icon(
//             Icons.add_circle_outline_outlined,
//             color: Colors.white,
//           ),
//           label: const Text(
//             "School",
//           ),
//           backgroundColor: GlobalVariables.lightBlueColor)
//       : FloatingActionButton(
//           heroTag: 'MainFAB',
//           onPressed: () {
//             if (isFab == true) return;
//             if (isFab == false) {
//               setState(() {
//                 isFab = true;
//               });
//             }
//           },
//           backgroundColor:
//               isFab ? GlobalVariables.lightBlueColor : Colors.white,
//           tooltip: 'Sticker',
//           child: Icon(
//             Icons.add,
//             color: isFab ? Colors.white : GlobalVariables.lightBlueColor,
//           ),
//         ),
//   bottomNavigationBar: BottomAppBar(
//       height: 50,
//       color: Colors.green,
//       shape: const CircularNotchedRectangle(),
//       child: Container(
//         width: MediaQuery.of(context).size.width,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             const Spacer(),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   isFab = false;
//                   _currentIndex = 0;
//                 });
//               },
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.home_outlined,
//                       color: _currentIndex == 0 && !isFab
//                           ? GlobalVariables.lightBlueColor
//                           : GlobalVariables.unselectedNavBarColor,
//                       size: _currentIndex == 0 && !isFab ? 15 : 18,
//                     ),
//                     Text(
//                       _currentIndex == 0 && !isFab ? 'Home' : '',
//                       style: TextStyle(
//                           color: _currentIndex == 0 && !isFab
//                               ? GlobalVariables.lightBlueColor
//                               : GlobalVariables.unselectedNavBarColor,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             const Spacer(),
//             const Spacer(),
//             const Spacer(),
//             InkWell(
//               onTap: () {
//                 setState(() {
//                   isFab = false;
//                   _currentIndex = 1;
//                 });
//               },
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.person_outline_outlined,
//                       color: _currentIndex == 1 && !isFab
//                           ? GlobalVariables.lightBlueColor
//                           : GlobalVariables.unselectedNavBarColor,
//                       size: _currentIndex == 1 && !isFab ? 28 : 24,
//                     ),
//                     Text(
//                       _currentIndex == 1 && !isFab ? 'Account' : '',
//                       style: TextStyle(
//                           color: _currentIndex == 1 && !isFab
//                               ? GlobalVariables.lightBlueColor
//                               : GlobalVariables.unselectedNavBarColor,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w600),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             const Spacer(),
//           ],
//         ),
//       )),
// );
