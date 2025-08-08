import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';

import '../constants/global_variables.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    ScrollController drawerScrollController = ScrollController();
    return Material(
      child: Drawer(
        width: MediaQuery.of(context).size.width * 0.70,
        child: Container(
            width: MediaQuery.of(context).size.width * 0.30,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
                color: GlobalVariables.lightBlueColor,
                borderRadius: BorderRadius.zero),
            child: ListView(
              controller: drawerScrollController,
              children: [
                Container(
                  color: Colors.white,
                  height: MediaQuery.of(context).size.height * 0.30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                          backgroundColor: GlobalVariables.lightBlueColor,
                          radius: 60,
                          child: Text("S",
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold))),
                      const SizedBox(
                        height: 5,
                      ),
                      Text("Dr.Sanjay",
                          style: TextStyle(
                              color: GlobalVariables.lightBlueColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 3,
                      ),
                      Text("+91123456780" ?? '',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 11,
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                buildMenuItem(
                    text: 'Account',
                    icon: Icons.person_outline,
                    ontap: () {
                      selectedItem(context, 0);
                    }),
                buildMenuItem(
                    text: 'Privacy & Security',
                    icon: Icons.lock_outline,
                    ontap: () {
                      selectedItem(context, 1);
                    }),
                buildMenuItem(
                    text: 'Help and Support',
                    icon: Icons.headphones,
                    ontap: () {
                      selectedItem(context, 2);
                    }),
                buildMenuItem(
                    text: 'About',
                    icon: Icons.question_mark_rounded,
                    ontap: () {
                      selectedItem(context, 3);
                    }),
                buildMenuItem(
                    text: 'Sign Out',
                    icon: Icons.logout_outlined,
                    ontap: () {
                      Provider.of<DoctorProvider>(context, listen: false)
                          .signOut();
                      // selectedItem(context, 4);
                    }),
              ],
            )),
      ),
    );
  }

  Widget buildMenuItem({
    required String text,
    required IconData icon,
    required VoidCallback ontap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.white, // GlobalVariables.lightBlueColor,
      ),
      title: Text(text,
          style: const TextStyle(
              color: Colors.white) // GlobalVariables.lightBlueColor),
          ),
      onTap: ontap,
    );
  }
}

void selectedItem(BuildContext context, int index) {
  Navigator.pop(context);
  // switch (index) {
  //   case 0:
  //     Navigator.pushNamed(context, CategoryScreen.route);
  //     break;
  //   case 1:
  //     Navigator.pushNamed(context, MyOrderScreen.route);
  //     break;
  //   case 2:
  //     Navigator.pushNamed(context, CartScreen.route);
  //     break;
  //   case 3:
  //     Navigator.pushNamed(context, MyWishListScreen.route);
  //     break;
  //   case 4:
  //     Navigator.pushNamed(context, OfferScreen.route);
  //     break;
  //   case 5:
  //     Navigator.pushNamed(context, TraceProductScreen.route);
  //     break;
  //   case 6:
  //     Navigator.pushNamed(context, ChatScreen.route);
  //     break;
  //   case 7:
  //     Navigator.pushNamed(context, AccountScreen.route);
  //     break;
  //   case 8:
  //     Navigator.pushNamed(context, NotificationScreen.route);
  //     break;
  //   case 9:
  //     Navigator.pushNamed(context, SettingScreen.route);
  //     break;
  //   case 10:
  //     Navigator.pushNamed(context, SignOutScreen.route);
  //     break;

  //   default:
  //}
}
