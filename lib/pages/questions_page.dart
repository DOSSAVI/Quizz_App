import 'package:flutter/material.dart';

class QuestionsPage extends StatefulWidget {
  final String theme;
  final String phase;

  QuestionsPage({required this.theme, required this.phase});

  @override
  State<QuestionsPage> createState() => _QuestionsPageState();
}

class _QuestionsPageState extends State<QuestionsPage> {
  final List<Map<String, dynamic>> questions = [
    {
      "question": "Qu'est-ce qu'une boucle ?",
      "options": ["Structure répétitive", "Condition", "Variable"],
      "selected": null,
      "answered": false
    },
    {
      "question": "Quel est le rôle du 'for' ?",
      "options": ["Répéter", "Comparer", "Afficher"],
      "selected": null,
      "answered": false
    },
  ];

  void validateAnswers() {
    setState(() {
      for (var q in questions) {
        q["answered"] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Réponses validées !")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Questions - ${widget.theme}")),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final q = questions[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(q["question"], style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                ...List.generate(q["options"].length, (optIndex) {
                  return RadioListTile(
                    title: Text(q["options"][optIndex]),
                    value: optIndex,
                    groupValue: q["selected"],
                    onChanged: q["answered"] ? null : (val) {
                      setState(() {
                        q["selected"] = val;
                      });
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: Icon(Icons.check),
        label: Text("Valider"),
        onPressed: validateAnswers,
      ),
    );
  }
}