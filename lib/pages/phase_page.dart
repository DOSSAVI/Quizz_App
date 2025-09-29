import 'package:flutter/material.dart';
import 'themes_page.dart';

class PhasesPage extends StatelessWidget {
  final List<Map<String, String>> phases = [
    {"title": "Phase 1", "desc": "Débutant - Algorithmique"},
    {"title": "Phase 2", "desc": "Intermédiaire - Programmation procédurale"},
    {"title": "Phase 3", "desc": "Avancé - POO"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Phases du Quizz")),
      body: ListView.builder(
        itemCount: phases.length,
        itemBuilder: (context, index) {
          final phase = phases[index];
          return ListTile(
            title: Text(phase["title"]!),
            subtitle: Text(phase["desc"]!),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => ThemesPage(phase: phase["title"]!),
              ));
            },
          );
        },
      ),
    );
  }
}