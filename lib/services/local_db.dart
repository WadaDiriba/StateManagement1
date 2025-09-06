

import 'package:state_managemnt1/providers/models/task.dart';
import 'package:state_managemnt1/providers/models/users.dart';

class LocalDB {
  static final LocalDB _instance = LocalDB._internal();
  factory LocalDB() => _instance;
  LocalDB._internal();

  // Store users
  final List<AppUser> _users = [];

  // Store tasks by userId
  final Map<String, List<Task>> _userTasks = {};

  // ---------------- USERS ----------------
  bool addUser(AppUser user) {
    if (_users.any((u) => u.email == user.email)) return false;
    _users.add(user);
    return true;
  }

  AppUser? getUser(String email, String password) {
    try {
      return _users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  // ---------------- TASKS ----------------
  List<Task> getTasks(String userId) {
    return _userTasks[userId] ?? [];
  }

  void addTask(String userId, Task task) {
    _userTasks.putIfAbsent(userId, () => []);
    _userTasks[userId]!.add(task);
  }

  void toggleTask(String userId, int index) {
    _userTasks[userId]![index].isDone = !_userTasks[userId]![index].isDone;
  }

  void clearCompleted(String userId) {
    _userTasks[userId]?.removeWhere((task) => task.isDone);
  }
}
