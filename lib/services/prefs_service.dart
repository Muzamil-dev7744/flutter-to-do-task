import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class PrefsService {
  static const key = "todo_list";

  static Future<void> save(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final data =
        tasks.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList(key, data);
  }

  static Future<List<Task>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(key);

    if (data == null) return [];

    return data
        .map((e) => Task.fromMap(jsonDecode(e)))
        .toList();
  }
}