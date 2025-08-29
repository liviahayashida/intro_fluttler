// import 'package:flutter/material.dart';

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() => _CounterScreenState();
// }

// class _CounterScreenState extends State<CounterScreen> {
//   int _counter = 0;
//   String _message = "Toque no botão para alterar o contador";
//   Color _counterColor = Colors.blue;
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   void _decrementCounter() {
//     setState(() {
//       _counter--;
//     });
//   }

//   void _resetCounter() {
//     setState(() {
//       _counter = 0;
//       _message = "Contador resetado";
//       _counterColor = Colors.blue;
//     });
//   }

//   void _updateMessage() {
//     if (_counter == 0) {
//       _message = "Contador Zerado";
//     } else if (_counter > 0) {
//       _message = "Contador Positivo ${_counter}";
//     } else {
//       _message = "Contador Negativo ${_counter}";
//     }
//   }

//   void _updateColor() {
//     if (_counter > 0) {
//       _counterColor = Colors.green;
//     } else if (_counter < 0) {
//       _counterColor = Colors.red;
//     } else {
//       _counterColor = Colors.blue;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  String _message = "Toque no botão para alterar o contador";
  Color _counterColor = Colors.blue;

  void _incrementCounter() {
    setState(() {
      _counter++;
      _updateMessage();
      _updateColor();
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
      _updateMessage();
      _updateColor();
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      _message = "Contador resetado";
      _counterColor = Colors.blue;
    });
  }

  void _updateMessage() {
    if (_counter == 0) {
      _message = "Contador Zerado";
    } else if (_counter > 0) {
      _message = "Contador Positivo $_counter";
    } else {
      _message = "Contador Negativo $_counter";
    }
  }

  void _updateColor() {
    if (_counter > 0) {
      _counterColor = Colors.green;
    } else if (_counter < 0) {
      _counterColor = Colors.red;
    } else {
      _counterColor = Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _message,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            Text(
              '$_counter',
              style: TextStyle(fontSize: 48, color: _counterColor),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text('+'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text('-'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _resetCounter,
                  child: const Text('Resetar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
