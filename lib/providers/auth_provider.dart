import 'package:flutter/material.dart';
import 'package:state_managemnt1/providers/models/users.dart';

import 'package:uuid/uuid.dart';

class AuthProvider with ChangeNotifier {
  final List<AppUser> _users = [];
  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;

  bool register(String name, String email, String password) {
    if (_users.any((u) => u.email == email)) return false;
    final newUser = AppUser(
      id: const Uuid().v4(),
      name: name,
      email: email,
      password: password,
    );
    _users.add(newUser);
    _currentUser = newUser;
    notifyListeners();
    return true;
  }

  bool login(String email, String password) {
    final user = _users.firstWhere(
      (u) => u.email == email && u.password == password,
      orElse: () => AppUser(id: "", name: "", email: "", password: ""),
    );
    if (user.id.isEmpty) return false;
    _currentUser = user;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
