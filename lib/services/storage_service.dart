import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class StorageService {
  static const String _counterKey = 'counter_value';
  static const String _tasksKey = 'todo_tasks';

  // Save the counter value
  static Future<bool> saveCounter(int value) async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setInt(_counterKey, value);
  }

  // Retrieve the counter value (default to 0 if not found)
  static Future<int> getCounter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_counterKey) ?? 0;
  }

  // Save the task list
  static Future<bool> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    // Convert Task objects to JSON strings
    final List<String> taskStrings = tasks
        .map((task) => jsonEncode(task.toJson()))
        .toList();
    return await prefs.setStringList(_tasksKey, taskStrings);
  }

  // Retrieve the task list (default to empty list if not found)
  static Future<List<Task>> getTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? taskStrings = prefs.getStringList(_tasksKey);
    if (taskStrings == null) {
      return [];
    }
    
    try {
      return taskStrings
          .map((taskStr) => Task.fromJson(jsonDecode(taskStr) as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // In case of any data corruption, return empty list
      return [];
    }
  }
}
