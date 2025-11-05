import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/task.dart';
import 'package:http/http.dart' as http;

class MyAPI {
  /// Lecture des tâches depuis un fichier JSON local (Card 1 & 2)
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

  /// Lecture des tâches API depuis le même fichier JSON (Card 3)
  Future<List<Task>> getTasksAPI() async {
    await Future.delayed(const Duration(seconds: 1));
    try {
      final dataString = await _loadAsset('assets/tasks.json');
      final Map<String, dynamic> json = jsonDecode(dataString);

      if (json.isNotEmpty && json["tasks_api"] != null) {
        final tasksApi = <Task>[];
        for (var element in json["tasks_api"]) {
          tasksApi.add(Task.fromJson(element));
        }
        return tasksApi;
      } else {
        return [];
      }
    } catch (e) {
      print("Erreur lors du chargement des tâches API: $e");
      return [];
    }
  }

  /// Exemple de récupération depuis une API REST externe
  Future<List<Task>> fetchTasksFromREST() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/todos'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        // Adapter cette méthode selon le modèle Task
        return jsonData.map((e) => Task.fromJson(e)).toList();
      } else {
        throw Exception('Échec du chargement depuis l\'API REST');
      }
    } catch (e) {
      print("Erreur API REST: $e");
      return [];
    }
  }

  /// Chargement du fichier JSON
  Future<String> _loadAsset(String path) async {
    return rootBundle.loadString(path);
  }
}
