import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/constants/global_variables.dart';
import 'package:student_dental_record_app/main_home_page.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/widgets/snackbar.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final formGlobalKey = GlobalKey<FormState>();

  // bool islogged = false;

  @override
  void initState() {
    // getSellerData();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn(BuildContext context) async {
    bool success = await Provider.of<DoctorProvider>(context, listen: false)
        .signInAndFetchDoctor(
            email: emailController.text, password: passwordController.text);

    if (success) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const MainHomePage()));
    } else {
      if (context.mounted) {
        showSnackBar(context, "You do not have access");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        minimum: EdgeInsets.zero,
        child: Scaffold(
          backgroundColor:
              Colors.white, // const Color.fromARGB(255, 232, 240, 236),
          //backgroundColor: Colors.grey[300],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: formGlobalKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //   TextField(controller: usernamecontroller),
                    // Container(
                    //   height: MediaQuery.of(context).size.height * 0.30,
                    //   width: MediaQuery.of(context).size.width * 0.90,
                    //   decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(12), color: pinkcolor),
                    // ),
                    const SizedBox(
                      height: 250,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Welcome Back!,",
                                style: TextStyle(
                                    // shadows: [
                                    //   Shadow(
                                    //       color:
                                    //          GlobalVariables.blueColor,
                                    //       offset: Offset.zero,
                                    //       blurRadius: 4),
                                    // ],
                                    color: GlobalVariables.blueColor,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),

                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 15.0),
                      child: Container(
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 7,
                              offset: Offset(1, 10),
                              color: Colors.grey.withOpacity(0.2)),
                          BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 7,
                              offset: Offset(10, 1),
                              color: Colors.grey.withOpacity(0.2))
                        ]),
                        child: TextFormField(
                            cursorColor: GlobalVariables.blueColor,
                            decoration: InputDecoration(
                                labelStyle: const TextStyle(
                                    color: GlobalVariables.blueColor),
                                hintText: 'Enter your Email',
                                labelText: 'Email',
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide.none),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: Colors.red,
                                      style: BorderStyle.solid,
                                      width: 2),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  gapPadding: 10,
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: GlobalVariables.blueColor,
                                      style: BorderStyle.solid,
                                      width: 1),
                                ),
                                focusColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: Colors.transparent,
                                      style: BorderStyle.solid,
                                      width: 5),
                                ),
                                prefixIcon: IconButton(
                                  icon: const Icon(
                                    Icons.email_outlined,
                                    color: GlobalVariables.blueColor,
                                    size: 18,
                                  ),
                                  onPressed: () {},
                                ),
                                fillColor: Colors.white,
                                filled: true),
                            controller: emailController,
                            validator: (email) {
                              if (email!.isEmpty) {
                                return 'Please fill in this field';
                              } else if (!RegExp(
                                      r'^[\w-\.]+@([\w-]+.)+[\w-]{2,4}$')
                                  .hasMatch(email)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            }),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 15.0),
                      child: Container(
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 7,
                              offset: Offset(1, 10),
                              color: Colors.grey.withOpacity(0.2)),
                          BoxShadow(
                              blurRadius: 10,
                              spreadRadius: 7,
                              offset: Offset(10, 1),
                              color: Colors.grey.withOpacity(0.2))
                        ]),
                        child: TextFormField(
                            cursorColor: GlobalVariables.blueColor,
                            decoration: InputDecoration(
                                labelStyle: const TextStyle(
                                    color: GlobalVariables.blueColor),
                                hintText: 'Enter your Password',
                                labelText: 'Password',
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide.none),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: Colors.red,
                                      style: BorderStyle.solid,
                                      width: 2),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  gapPadding: 10,
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: GlobalVariables.blueColor,
                                      style: BorderStyle.solid,
                                      width: 1),
                                ),
                                focusColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: const BorderSide(
                                      color: Colors.transparent,
                                      style: BorderStyle.solid,
                                      width: 5),
                                ),
                                prefixIcon: IconButton(
                                  icon: const Icon(
                                    Icons.lock_outline,
                                    color: GlobalVariables.blueColor,
                                    size: 18,
                                  ),
                                  onPressed: () {},
                                ),
                                fillColor: Colors.white,
                                filled: true),
                            controller: passwordController,
                            validator: (val) {
                              if (val!.isEmpty && val.length < 5) {
                                return 'Password should have min 5 characters ';
                              }
                              // else if (!RegExp(
                              //         r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~`)\%\-(_+=;:,.<>/?"[{\]}\|^]).{8,}$')
                              //     .hasMatch(val)) {
                              //   return 'Please enter a valid password';
                              // }
                              return null;
                            }),
                      ),
                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    // Align(
                    //   alignment: Alignment.centerRight,
                    //   child: TextButton(
                    //       onPressed: () {},
                    //       child: const Text(
                    //         'Forgot Password?',
                    //         style: TextStyle(
                    //             color: GlobalVariables.blueColor,
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w500),
                    //       )),
                    // ),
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
                              await _signIn(context);
                            }
                          },
                          child: const Text(
                            "Submit",
                            style: TextStyle(color: Colors.white),
                          ));
                    }),
                    const SizedBox(
                      height: 40,
                    ),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     Text(
                    //       "Don't have an account?",
                    //       style: TextStyle(
                    //         wordSpacing: 2,
                    //         fontSize: 15,
                    //         color: Colors.black87,
                    //         fontWeight: FontWeight.w500,
                    //       ),
                    //     ),
                    //     const SizedBox(
                    //       width: 8,
                    //     ),
                    //     InkWell(
                    //       onTap: () {
                    //         // Navigator.push(
                    //         //     context,
                    //         //     MaterialPageRoute(
                    //         //         builder: (context) => const SigninScreen()));
                    //       },
                    //       child: const Text(
                    //         "SIGN UP",
                    //         style: TextStyle(
                    //             fontSize: 15,
                    //             letterSpacing: 1,
                    //             fontWeight: FontWeight.w700,
                    //             color: GlobalVariables.blueColor),
                    //       ),
                    //     )
                    //   ],
                    // ),

                    // TextField(
                    //   controller: passwordcontroller,
                    // )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
