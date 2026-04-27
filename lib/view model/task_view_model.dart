import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:task/model/task_model.dart';
import 'package:task/services/task_services.dart';

class TaskViewModel extends ChangeNotifier {
  final TaskServices _services = TaskServices();
  List<TaskModel> tasks = [];
  Future<void> loadTasks() async {
    tasks = await _services.getTasks();
    notifyListeners();
  }

  Future<void> updateTask(int index, TaskModel task) async {
    await _services.updateTask(index, task);
    await loadTasks();
  }

  Future<void> deleteTask(int index) async {
    await _services.deleteTask(index);
    await loadTasks();
  }
}
