import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'home_page.dart';

class RegisterPage extends StatefulWidget {
  final String email;

  RegisterPage({required this.email});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final ApiService api = ApiService();
  bool isLoading = false;

  void handleRegister() async {
    final name = nameController.text.trim();
    final email = widget.email;

    print("Nom saisi : $name");
    print("Email transmis : $email");

    if (name.isEmpty) return;

    setState(() => isLoading = true);

    final user = await api.register(widget.email, name);
    setState(() => isLoading = false);

    if (user != null) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>  HomePage(email: email)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur lors de l'inscription")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inscription")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Nom", style: TextStyle(fontSize: 18)),
              TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: "Entrez votre nom"),
              ),
              SizedBox(height: 20),
              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: handleRegister,
                      child: Text("S'inscrire"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}