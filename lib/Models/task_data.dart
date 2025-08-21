import 'package:flutter/material.dart';
import 'tasks.dart';

class TaskData extends ChangeNotifier {
  List<Task> tasks = [];
  void addTask(String newTaskTitel) {
    tasks.add(Task(name: newTaskTitel));
    notifyListeners();
  }

  void updateTask(Task task) {
    task.doneChange();
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }
}
