import 'package:flutter/material.dart';
import 'package:flutter_application_/material_app.dart';

void main() { //executa a aplicação
  runApp(const MainApp()); // classe principal
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialAppWidget(); 
  }
}