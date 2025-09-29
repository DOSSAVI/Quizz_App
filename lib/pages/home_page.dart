import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final String email;
  final String? name;

  HomePage({required this.email, this.name});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      _buildStatsPage(),
      _buildPhasesPage(),
      _buildThemesPage(),
      _buildQuestionsPage(),
    ]);
  }

  Widget _buildStatsPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Bienvenue ${widget.name ?? widget.email}", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          Text(" Vos points cumulés :", style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          Text("Phase 1 : 20 points"),
          Text("Phase 2 : 15 points"),
          Text("Phase 3 : 25 points"),
        ],
      ),
    );
  }

  Widget _buildPhasesPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Phases du Quizz", style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          Text("Phase 1 : Débutant - Algorithmique"),
          Text("Phase 2 : Intermédiaire - Programmation procédurale"),
          Text("Phase 3 : Avancé - POO"),
        ],
      ),
    );
  }

  Widget _buildThemesPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(" Thèmes disponibles", style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          Text("Les systèmes de numération"),
          Text("Les boucles"),
          Text("Les conditions"),
        ],
      ),
    );
  }

  Widget _buildQuestionsPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(" Questions", style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          Text("Qu'est-ce qu'une boucle ?"),
          Text("Quel est le rôle du 'for' ?"),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz App"),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              // Action pour modifier nom/email
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'Phases'),
          BottomNavigationBarItem(icon: Icon(Icons.topic), label: 'Thèmes'),
          BottomNavigationBarItem(icon: Icon(Icons.question_answer), label: 'Questions'),
        ],
      ),
    );
  }
}