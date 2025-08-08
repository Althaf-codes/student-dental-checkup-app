import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../constants/global_variables.dart';
import '../../widgets/setting_card.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 50,
                  ),
                  Center(
                    child: Text(
                      'Your Profile',
                      style: TextStyle(
                          color: Colors.indigo[900],
                          fontSize: 23,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.90,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              const CircleAvatar(
                                  child: Text("S",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 40,
                                          fontWeight: FontWeight.bold)),
                                  backgroundColor:
                                      GlobalVariables.lightBlueColor,
                                  radius: 70),
                              Positioned(
                                bottom: 1,
                                right: -10,
                                child: Container(
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.indigo[900]),
                                  child: IconButton(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.add_a_photo_outlined,
                                        size: 25,
                                        color: Colors.white,
                                      )),
                                ),
                              )
                            ],
                          ),
                        ),

                        const SizedBox(
                          height: 40,
                        ),
                        SettingCard(
                            icon: Icons.person_outline, text: 'Account'),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        // SettingCard(
                        //     icon: FontAwesomeIcons.bell, text: 'Notification'),
                        // Divider(),
                        // const SizedBox(
                        //   height: 10,
                        // ),

                        // SettingCard(
                        //     icon: Icons.visibility_outlined, text: 'Appearance'),
                        // Divider(),
                        // const SizedBox(
                        //   height: 10,
                        // ),
                        SettingCard(
                            icon: Icons.lock_outline,
                            text: 'Privacy & Security'),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        SettingCard(
                            icon: Icons.headphones, text: 'Help and Support'),
                        const Divider(),
                        const SizedBox(
                          height: 10,
                        ),
                        SettingCard(
                            icon: FontAwesomeIcons.questionCircle,
                            text: 'About'),
                        const Divider(),
                        const SizedBox(
                          height: 20,
                        ),
                        GestureDetector(
                          onTap: () async {
                            // await Provider.of<FirebaseAuthMethods>(context,
                            //         listen: false)
                            //     .signOut(context);
                            //await context.read<FirebaseAuthMethods>().signOut(context);
                          },
                          child: SettingCard(
                              icon: Icons.logout_outlined, text: 'Sign Out'),
                        ),
                        const Divider(),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
