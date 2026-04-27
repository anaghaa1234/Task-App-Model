import 'package:hive/hive.dart';
import 'package:task/model/task_model.dart';

class TaskServices {
  static const String boxName = "task";
  Future<void> addTask(TaskModel task) async {
    final box = await Hive.openBox<TaskModel>(boxName);
    await box.add(task);
  }

  Future<List<TaskModel>> getTasks() async {
    final box = await Hive.openBox<TaskModel>(boxName);
    return box.values.toList();
  }

  Future<void> updateTask(int index, TaskModel task) async {
    final box = await Hive.openBox<TaskModel>(boxName);
    await box.putAt(index, task);
  }

  Future<void> deleteTask(int index) async {
    final box = await Hive.openBox<TaskModel>(boxName);
    await box.deleteAt(index);
  }
}
