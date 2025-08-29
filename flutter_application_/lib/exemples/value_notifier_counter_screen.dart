import 'package:flutter/material.dart';

class UserProfileModel extends ChangeNotifier {
  //encapsulamento
  String _name = 'Daniel';
  int _age = 22;
  String _email = 'daniel@gmail.com';
  bool _isOnline = false;
  List<String> _hobbies = ['Programação', 'Literatura'];

  String get name => _name; //dentro da classe _name, fora name
  int get age => _age;
  String get email => _email;
  bool get isOnline => _isOnline;
  List<String> get hobbies => List.unmodifiable(_hobbies);

  void updateName(String newName) {
    _name = newName;
    notifyListeners();
  }

  void updateAge(int newAge) {
    _age = newAge;
    notifyListeners();
  }

  void updateEmail(String newEmail) {
    _email = newEmail;
    notifyListeners();
  }

  void toggleOnlineStatus() {
    _isOnline = !_isOnline;
    notifyListeners();
  }

  void addHobby(String hobby) {
    if (!_hobbies.contains(hobby)) {
      _hobbies.add(hobby);
      notifyListeners();
    }
  }

  void removehobby(String hobby) {
    _hobbies.remove(hobby);
    notifyListeners();
  }

  void reset() {
    _name = 'Daniel';
    _age = 22;
    _email = 'daneiel@gmail.com';
    _isOnline = false;
    _hobbies = ['Programação', 'Literatura'];
    notifyListeners();
  }
}



// class Counter {
//   final ValueNotifier<int> count = ValueNotifier<int>(0);

//   void incrementCount() {
//     count.value++;
//   }
// }

// class CounterApp extends StatefulWidget {
//   @override
//   _CounterAppState createState() => _CounterAppState();
// }

// class _CounterAppState extends State<CounterApp> {
//   final Counter counter = Counter();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Counter App'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Text(
//               'Count:',
//             ),
//             ValueListenableBuilder<int>(
//               valueListenable: counter.count,
//               builder: (BuildContext context, int value,child) {
//                 return Text(
//                   '$value',
//                   style: Theme.of(context).textTheme.headline4,
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             counter.incrementCount();
//           });
//         },
//         tooltip: 'Increment',
//         child: Icon(Icons.add),
//       ),
//     );
//   }


// import 'package:flutter/material.dart';

// class CounterScreenValueNotifier extends StatefulWidget {
//   const CounterScreenValueNotifier({super.key});

//   @override
//   State<CounterScreenValueNotifier> createState() => _CounterScreenState();
// }

// class _CounterScreenState extends State<CounterScreenValueNotifier> {
//   int _counter = 0;
//   String _message = "Toque no botão para alterar o contador";
//   Color _counterColor = Colors.blue;

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//       _updateMessage();
//       _updateColor();
//     });
//   }

//   void _decrementCounter() {
//     setState(() {
//       _counter--;
//       _updateMessage();
//       _updateColor();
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
//       _message = "Contador Positivo $_counter";
//     } else {
//       _message = "Contador Negativo $_counter";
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
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Contador'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               _message,
//               style: const TextStyle(fontSize: 18),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               '$_counter',
//               style: TextStyle(fontSize: 48, color: _counterColor),
//             ),
//             const SizedBox(height: 24),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: _incrementCounter,
//                   child: const Text('+'),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: _decrementCounter,
//                   child: const Text('-'),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: _resetCounter,
//                   child: const Text('Resetar'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class CounterScreenValueNotifier extends StatefulWidget {
//   const CounterScreenValueNotifier({super.key});

//   @override
//   State<CounterScreenValueNotifier> createState() =>
//       CounterScreenValueNotifierState();
// }

// class CounterScreenValueNotifierState
//     extends State<CounterScreenValueNotifier> {
//   final ValueNotifier<int> _counterNotifier = ValueNotifier<int>(0);
//   String _message = "Toque no botão para alterar o contador";
//   Color _counterColor = Colors.blue;

//   @override
//   void dispose() {
//     // Importante: sempre dispose dos ValueNotifiers para evitar memory leaks
//     _counterNotifier.dispose();
//     super.dispose();
//   }

//   void _incrementNumber() {
//     _counterNotifier.value++;
//     _updateColor();
//   }

//   void _decrementNumber() {
//     _counterNotifier.value--;
//     _updateColor();
//   }

//   void _resetCounter() {
//     setState(() {
//       _counterNotifier.value = 0;
//       _message = "Contador resetado";
//       _counterColor = Colors.blue;
//     });
//   }

  // void _updateMessage() {
  //   if (_counterNotifier.value == 0) {
  //     _message = "Contador Zerado";
  //   } else if (_counterNotifier.value > 0) {
  //     _message = "Contador Positivo ${_counterNotifier.value}";
  //   } else {
  //     _message = "Contador Negativo ${_counterNotifier.value}";
  //   }
//   // }

//   void _updateColor() {
//     if (_counterNotifier.value > 0) {
//       _counterColor = Colors.green;
//     } else if (_counterNotifier.value < 0) {
//       _counterColor = Colors.red;
//     } else {
//       _counterColor = Colors.blue;
//     }

//     @override
//     Widget build(BuildContext context) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('ValueNotifier'),
//           backgroundColor: Colors.purple,
//           foregroundColor: Colors.white,
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               // Card para exemplo de texto
//               const SizedBox(height: 20),

//               // Card para exemplo de número
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       const Text(
//                         'Exemplo 2: ValueNotifier<int>',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       ValueListenableBuilder<int>(
//                         valueListenable: _counterNotifier,
//                         builder: (context, value, child) {
//                           return Text(
//                             'Número: $value',
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                               color: value > 5 ? Colors.green : Colors.blue,
//                             ),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 24),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ElevatedButton(
//                             onPressed: _incrementNumber,
//                             child: const Text('Incrementar'),
//                           ),
//                           const SizedBox(width: 10),
//                           ElevatedButton(
//                             onPressed: _decrementNumber,
//                             child: const Text('Decrementar'),
//                           ),
//                           const SizedBox(width: 10),
//                           ElevatedButton(
//                             onPressed: _resetCounter,
//                             child: const Text('Resetar'),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       );
//     }
//   }
// }

// // _---------------------------------------------------------

// import 'package:flutter/material.dart';

// /// Exemplo simples de ValueNotifier
// /// ValueNotifier é uma classe que estende ChangeNotifier e mantém um único valor
// /// Quando o valor muda, todos os listeners são notificados automaticamente
// class SimpleValueNotifierExample extends StatefulWidget {
//   const SimpleValueNotifierExample({super.key});

//   @override
//   State<SimpleValueNotifierExample> createState() =>
//       _SimpleValueNotifierExampleState();
// }

// class _SimpleValueNotifierExampleState
//     extends State<SimpleValueNotifierExample> {
//   // ValueNotifier para armazenar um número
//   final ValueNotifier<int> _numberNotifier = ValueNotifier<int>(0);

//   @override
//   void dispose() {
//     // Importante: sempre dispose dos ValueNotifiers para evitar memory leaks
//     _numberNotifier.dispose();
//     super.dispose();
//   }

//   void _incrementNumber() {
//     _numberNotifier.value++;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('ValueNotifier Simples'),
//         backgroundColor: Colors.purple,
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Card para exemplo de texto
//             const SizedBox(height: 20),

//             // Card para exemplo de número
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     const Text(
//                       'Exemplo 2: ValueNotifier<int>',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     ValueListenableBuilder<int>(
//                       valueListenable: _numberNotifier,
//                       builder: (context, value, child) {
//                         return Text(
//                           'Número: $value',
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: value > 5 ? Colors.green : Colors.blue,
//                           ),
//                         );
//                       },
//                     ),
//                     const SizedBox(height: 10),
//                     ElevatedButton(
//                       onPressed: _incrementNumber,
//                       child: const Text('Incrementar'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Card para exemplo de booleano
//           ],
//         ),
//       ),
//     );
//   }
// }


