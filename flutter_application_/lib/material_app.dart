import 'package:flutter/material.dart';
// import 'package:flutter_application_/pages/counter_screen_page.dart';
import 'package:flutter_application_/pages/home_screen.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});
 // retorno de um dos widgets
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: HomeScreen(),
        ),
      ),
    );
  }
}
