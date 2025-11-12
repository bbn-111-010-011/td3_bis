import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  // Si vous avez mytheme.dart fourni par Moodle, utilisez-le ici :
  // runApp(MaterialApp(title: 'TD2', theme: MyTheme.darkTheme, home: const Home()));

  final baseDark = ThemeData.dark();
  final textTheme = GoogleFonts.robotoTextTheme(baseDark.textTheme);

  runApp(MaterialApp(
    title: 'TD2',
    theme: baseDark.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        titleTextStyle: textTheme.headlineSmall?.copyWith(fontSize: 20),
      ),
    ),
    home: const Home(),
  ));
}

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  static const List<Widget> _pages = <Widget>[
    GeneratedTasksPage(),
    FutureTasksPage(),
    RestTasksPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TD2 - Gestion de tâches',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Générées'),
          BottomNavigationBarItem(icon: Icon(Icons.file_copy), label: 'Depuis JSON'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'REST'),
        ],
      ),
    );
  }
}


class GeneratedTasksPage extends StatelessWidget {
  const GeneratedTasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Page Générées'));
  }
}

class FutureTasksPage extends StatelessWidget {
  const FutureTasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Page Depuis JSON'));
  }
}

class RestTasksPage extends StatelessWidget {
  const RestTasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Page REST'));
  }
}
