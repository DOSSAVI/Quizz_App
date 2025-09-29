import 'package:flutter/material.dart';
import 'questions_page.dart';

class ThemesPage extends StatelessWidget {
  final String phase;
  final List<String> themes = [
    "Les systèmes de numération",
    "Les boucles",
    "Les conditions"
  ];

  ThemesPage({required this.phase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Thèmes - $phase")),
      body: ListView.builder(
        itemCount: themes.length,
        itemBuilder: (context, index) {
          final theme = themes[index];
          return ListTile(
            title: Text(theme),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => QuestionsPage(theme: theme, phase: phase),
              ));
            },
          );
        },
      ),
    );
  }
}