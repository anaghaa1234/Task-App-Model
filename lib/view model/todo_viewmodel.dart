import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:task/model/todo_model.dart';

class TodoViewmodel extends ChangeNotifier {
  final Box<TodoModel> _todoBox = Hive.box<TodoModel>('todos');

  List<TodoModel> get todos => _todoBox.values.toList();

  List<TodoModel> get activeTodos =>
      _todoBox.values.where((t) => !t.isCompleted).toList();

  List<TodoModel> get completedTodos =>
      _todoBox.values.where((t) => t.isCompleted).toList();

  void addTask(String title, String desc) {
    final todo = TodoModel(
      title: title,
      description: desc,
    );

    _todoBox.add(todo);
    notifyListeners();
  }

  void toggleTask(TodoModel todo) {
    todo.isCompleted = !todo.isCompleted;
    todo.save();
    notifyListeners();
  }

  void deleteTask(TodoModel todo) {
    todo.delete();
    notifyListeners();
  }
}