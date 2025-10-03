import 'package:flutter/material.dart';

class UserProfileModel extends ChangeNotifier {
  String _name = 'Daniel';
  int _age = 22;
  String _email = 'daniel@gmail.com';
  bool _isOnline = false;
  final List<String> _hobbies = ['Programação', 'Literatura'];

  String get name => _name;
  int get age => _age;
  String get email => _email;
  bool get isOnline => _isOnline;
  List<String> get hobbies => List.unmodifiable(_hobbies);

  void updateName(String newName) {
    if (newName.isEmpty) return;
    _name = newName;
    notifyListeners();
  }

  void updateAge(int newAge) {
    _age = newAge;
    notifyListeners();
  }

  void updateEmail(String newEmail) {
    if (newEmail.isEmpty) return;
    _email = newEmail;
    notifyListeners();
  }

  void toggleOnlineStatus() {
    _isOnline = !_isOnline;
    notifyListeners();
  }

  void addHobby(String hobby) {
    if (hobby.isEmpty) return;
    if (!_hobbies.contains(hobby)) {
      _hobbies.add(hobby);
      notifyListeners();
    }
  }

  void removeHobby(String hobby) {
    _hobbies.remove(hobby);
    notifyListeners();
  }

  void reset() {
    _name = 'Daniel';
    _age = 22;
    _email = 'daniel@gmail.com';
    _isOnline = false;
    _hobbies
      ..clear()
      ..addAll(['Programação', 'Literatura']);
    notifyListeners();
  }
}

/// Widget que usa o modelo corretamente
class ChangeNotifierCounterScreen extends StatefulWidget {
  const ChangeNotifierCounterScreen({super.key});

  @override
  State<ChangeNotifierCounterScreen> createState() =>
      _ChangeNotifierCounterScreenState();
}

class _ChangeNotifierCounterScreenState
    extends State<ChangeNotifierCounterScreen> {
  final UserProfileModel _userModel = UserProfileModel();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _hobbyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = _userModel.name;
    // atualiza a UI quando o modelo notificar
    _userModel.addListener(_onModelChanged);
  }

  void _onModelChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _userModel.removeListener(_onModelChanged);
    _userModel.dispose();
    _nameController.dispose();
    _hobbyController.dispose();
    super.dispose();
  }

  void _updateName() {
    final text = _nameController.text.trim();
    if (text.isNotEmpty) {
      _userModel.updateName(text);
    }
  }

  void _addHobby() {
    final text = _hobbyController.text.trim();
    if (text.isNotEmpty) {
      _userModel.addHobby(text);
      _hobbyController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Uso simples do modelo para apresentar dados
    return Scaffold(
      appBar: AppBar(title: const Text('ChangeNotifier Example')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Nome: ${_userModel.name}', style: const TextStyle(fontSize: 18)),
            Text('Idade: ${_userModel.age}', style: const TextStyle(fontSize: 16)),
            Text('Email: ${_userModel.email}', style: const TextStyle(fontSize: 16)),
            Row(
              children: [
                const Text('Online:'),
                Switch(
                  value: _userModel.isOnline,
                  onChanged: (_) => _userModel.toggleOnlineStatus(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Atualizar nome'),
            ),
            ElevatedButton(onPressed: _updateName, child: const Text('Salvar nome')),
            const SizedBox(height: 12),
            TextField(
              controller: _hobbyController,
              decoration: const InputDecoration(labelText: 'Adicionar hobby'),
            ),
            ElevatedButton(onPressed: _addHobby, child: const Text('Adicionar hobby')),
            const SizedBox(height: 16),
            const Text('Hobbies:', style: TextStyle(fontWeight: FontWeight.bold)),
            for (final hobby in _userModel.hobbies)
              ListTile(
                title: Text(hobby),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _userModel.removeHobby(hobby),
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _userModel.reset,
              child: const Text('Resetar modelo'),
            ),
          ],
        ),
      ),
    );
  }
}