import 'package:flutter/material.dart';
import 'package:state_managemnt1/providers/models/task.dart';

import '../services/local_db.dart';

class TaskProvider with ChangeNotifier {
  final String userId;
  final LocalDB _db = LocalDB();

  TaskProvider(this.userId);

  List<Task> get tasks => _db.getTasks(userId);

  void addTask(String title) {
    _db.addTask(userId, Task(title: title, category: ''));
    notifyListeners();
  }

  void toggleTask(int index) {
    _db.toggleTask(userId, index);
    notifyListeners();
  }

  void clearCompleted() {
    _db.clearCompleted(userId);   // ✅ now uses the userId
    notifyListeners();
  }

  getTasksByCategory(String cat) {}

  void toggleTaskStatus(task) {}
}
