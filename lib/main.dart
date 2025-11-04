import 'package:flutter/material.dart';
import 'UI/mytheme.dart';
import 'ViewModel/home.dart';

void main() {
  runApp(MyTD2App());
}

class MyTD2App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = MyTheme.dark();
    return MaterialApp(
      theme: theme,
      title: 'TD2',
      home: Home(),
    );
  }
}

class Task {
  int id;
  String title;
  List<String> tags;
  int nbhours;
  int difficulty;
  String description;

  Task({
    required this.id,
    required this.title,
    required this.tags,
    required this.nbhours,
    required this.difficulty,
    required this.description,
  });

  static List<Task> generateTask(int i) {
    List<Task> tasks = [];
    for (int n = 0; n < i; n++) {
      tasks.add(Task(
        id: n,
        title: "title $n",
        tags: ['tag $n', 'tag ${n + 1}'],
        nbhours: n + 1,
        difficulty: (n % 5) + 1,
        description: "Description de la tâche $n",
      ));
    }
    return tasks;
  }
}
