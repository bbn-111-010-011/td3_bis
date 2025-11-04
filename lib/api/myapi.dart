import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/task.dart';
import 'package:http/http.dart' as http;

class MyAPI {
  /// Lecture des tâches depuis un fichier JSON local
  Future<List<Task>> getTasks() async {
    await Future.delayed(const Duration(seconds: 1));
    try {
      final dataString = await _loadAsset('assets/tasks.json');
      final Map<String, dynamic> json = jsonDecode(dataString);

      if (json.isNotEmpty && json["tasks"] != null) {
        final tasks = <Task>[];
        for (var element in json["tasks"]) {
          tasks.add(Task.fromJson(element));
        }
        return tasks;
      } else {
        return [];
      }
    } catch (e) {
      print("Erreur lors du chargement des tâches: $e");
      return [];
    }
  }

  Future<String> _loadAsset(String path) async {
    return rootBundle.loadString(path);
  }
}
