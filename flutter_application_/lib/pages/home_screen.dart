import 'package:flutter/material.dart';
// import 'package:flutter_application_/pages/gps_page.dart';
// import 'package:flutter_application_/components/custom_card.dart';
// import 'package:flutter_application_/exemples/change_notifier_counter_screen.dart';
import 'package:flutter_hardware_resources/pages/gps_page.dart' show GpsPage;
import '../components/custom_card.dart';
import '../exemples/change_notifier_counter_screen.dart';
// import 'package:flutter_application_/exemples/simple_change_notifier_example.dart';
// import 'package:flutter_application_/exemples/value_notifier_counter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  CustomCard(
                    tittle: 'Counter String',
                    description: 'Exemplo Contador',
                    icon: Icons.add_circle_outline,
                    destination: ChangeNotifierCounterScreen(),
                  ),
                  CustomCard(
                    tittle: 'GPS Page',
                    description: 'Exemplo de localização GPS',
                    icon: Icons.gps_fixed,
                    destination: GpsPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
