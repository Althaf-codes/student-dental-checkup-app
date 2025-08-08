import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_dental_record_app/firebase_options.dart';
import 'package:student_dental_record_app/providers/doctor_provider.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/add_patient_dental_checkup2_adult_screen.dart';
import 'package:student_dental_record_app/screen/AddNewRecord/components/add_patient_dental_checkup2_child.dart';

import 'package:student_dental_record_app/screen/AddNewRecord/components/tooth_screen.dart';

import 'package:student_dental_record_app/screen/Auth/sign_in_screen.dart';
import 'package:student_dental_record_app/main_home_page.dart';
import 'package:student_dental_record_app/screen/Home/home_screen.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  if (kIsWeb) {
    runApp(DevicePreview(
        backgroundColor: Colors.white,
        enabled: true,
        defaultDevice: Devices.ios.iPhone13ProMax,
        isToolbarVisible: true,
        availableLocales: [Locale('en', 'US')],
        tools: const [
          DeviceSection(
            model: true, // Option to change device model to fit your needs
            orientation: false, // Lock to portrait for consistent demo
            frameVisibility: false, // Hide frame options
            virtualKeyboard: false, // Hide keyboard
          ),

          // Theme switching section
          // SystemSection(
          //   locale: false, // Hide language options - we're keeping it English only
          //   theme: false, // Show theme switcher if your app has dark/light modes
          // ),

          // Disable accessibility for demo simplicity
          // AccessibilitySection(
          //   boldText: false,
          //   invertColors: false,
          //   textScalingFactor: false,
          //   accessibleNavigation: false,
          // ),

          // Hide extra settings to keep demo focused
          // SettingsSection(
          //   backgroundTheme: false,
          //   toolsTheme: false,
          // ),
        ],

        // Curated list of devices for comprehensive preview
        devices: [
          // ... Devices.all, // uncomment to see all devices

          // Popular Android Devices
          Devices.android.samsungGalaxyA50, // Mid-range
          Devices.android.samsungGalaxyNote20, // Large screen
          Devices.android.samsungGalaxyS20, // Flagship
          Devices.android.samsungGalaxyNote20Ultra, // Premium
          Devices.android.onePlus8Pro, // Different aspect ratio
          Devices.android.sonyXperia1II, // Tall screen

          // Popular iOS Devices
          Devices.ios.iPhoneSE, // Small screen
          Devices.ios.iPhone12, // Standard size
          Devices.ios.iPhone12Mini, // Compact
          Devices.ios.iPhone12ProMax, // Large
          Devices.ios.iPhone13, // Latest standard
          Devices.ios.iPhone13ProMax, // Latest large
          Devices.ios.iPhone13Mini, // Latest compact
          // Devices.ios.iPhoneSE, // Budget option
        ],

        /// Your app's entry point
        builder: (context) => const MyApp()));
  } else {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DoctorProvider())
      ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          home: const AuthWrapper()
          // const AddPatientDentalCheckupDetails2AdultScreen()
          //  const ToothScreen()
          // //const AddPatientScreen() //const AuthWrapper(),
          // const AddSchoolScreen() // const AuthWrapper(), //const MainHomePage(),
          ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (snapshot.hasData) {
            // User is logged in, fetch doctor data

            Provider.of<DoctorProvider>(context, listen: false).getDoctor();
            //     .then((val) {
            //   if (val) {
            //     return const MainHomePage();
            //   } else {
            //     return const SignInScreen();
            //   }
            // });

            return const MainHomePage();
          } else {
            return const SignInScreen(); // SignUnScreen();
          }
        });
  }
}

// class FirestoreCheck extends StatelessWidget {
//   final User user;
//    const FirestoreCheck({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<bool>(
//       future:Provider.of<DoctorProvider>(context,listen: false).signInAndFetchDoctor(email: user.email!, password);
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return CircularProgressIndicator();
//         } else if (snapshot.hasData && snapshot.data!.exists) {
//           return const MainHomePage();
//         } else {
//           FirebaseAuth.instance.signOut();
//           return const SignInScreen();
//         }
//       },
//     );
//   }
// }
