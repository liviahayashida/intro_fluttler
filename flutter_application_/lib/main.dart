import 'package:flutter/material.dart';
// import 'package:flutter_application_/pages/home_screen.dart';
import 'package:flutter_hardware_resources/pages/home_screen.dart' show HomeScreen;



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}