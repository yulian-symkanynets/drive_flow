import 'package:drive_trace_app/screens/main_screen_navigation.dart';
import 'package:drive_trace_app/screens/home_screen.dart';
import 'package:drive_trace_app/screens/rides_screen.dart';
import 'package:drive_trace_app/screens/test_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainScreenNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}
