import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/task.dart';
import 'detail.dart';

class Ecran3 extends StatefulWidget {
  const Ecran3({super.key});

  @override
  State<Ecran3> createState() => _Ecran3State();
}

class _Ecran3State extends State<Ecran3> {
  late Future<List<Task>> _futureTasks;

  @override
  void initState() {
    super.initState();
    _futureTasks = fetchTasksFromREST();
  }

  /// 🔹 Récupération des données depuis l'API REST
  Future<List<Task>> fetchTasksFromREST() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      final List<Task> tasks = data.take(10).map((json) {
        return Task(
          id: json['id'] ?? 0,
          title: json['title'] ?? '',
          tags: ['API', 'REST'],
          nbhours: 0,
          difficulty: 1,
          description: 'Tâche récupérée depuis JSONPlaceholder',
          color: Colors.orangeAccent, 
        );
      }).toList();
      return tasks;
    } else {
      throw Exception('Erreur lors du chargement depuis l’API REST');
    }
  }

  @override
  Widget build(BuildContext context) {
   
    return Theme(
      data: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orangeAccent,
          foregroundColor: Colors.black,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('API REST'),
          centerTitle: true,
        ),
        backgroundColor: Colors.grey[100], // même ton que card2
        body: FutureBuilder<List<Task>>(
          future: _futureTasks,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Erreur : ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Aucune tâche trouvée'));
            }

            final tasks = snapshot.data!;

            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  color: Colors.white,
                  elevation: 7,
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orangeAccent,
                      child: Text(task.id.toString()),
                    ),
                    title: Text(
                      task.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    subtitle: Text(
                      task.tags.join(' '),
                      style: const TextStyle(color: Colors.black54),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: Colors.black54),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Detail(task: task),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
