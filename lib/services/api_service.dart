import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://127.0.0.1:8000/api'; // Remplace par ton IP locale si tu testes sur mobile

  /// 🔐 Vérifie si l'utilisateur existe
  Future<Map<String, dynamic>?> login(String email) async {
  try {
    final response = await http.get(Uri.parse('$baseUrl/users/$email'));

    print("📥 Status code login: ${response.statusCode}");
    print("📥 Réponse login: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // ✅ utilisateur trouvé
    } else if (response.statusCode == 404) {
      print("❌ Utilisateur non trouvé");
      return null;
    } else {
      throw Exception('Erreur login: ${response.statusCode}');
    }
  } catch (e) {
    print("Erreur login: $e");
    return null;
  }
}

  /// 📝 Crée un nouvel utilisateur
  Future<Map<String, dynamic>?> register(String email, String name) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'name': name}),
      );

      if (response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Erreur inscription: ${response.statusCode}');
      }
    } catch (e) {
      print("Erreur register: $e");
      return null;
    }
  }

  /// 📦 Récupère toutes les phases
  Future<List<dynamic>> getPhases() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/phases'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Erreur phases: ${response.statusCode}');
      }
    } catch (e) {
      print("Erreur getPhases: $e");
      return [];
    }
  }

  /// 🎯 Récupère tous les thèmes
  Future<List<dynamic>> getThemes() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/themes'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Erreur themes: ${response.statusCode}');
      }
    } catch (e) {
      print("Erreur getThemes: $e");
      return [];
    }
  }

  /// ❓ Récupère toutes les questions
  Future<List<dynamic>> getQuestions() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/questions'));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Erreur questions: ${response.statusCode}');
      }
    } catch (e) {
      print("Erreur getQuestions: $e");
      return [];
    }
  }
}