// ============================================================
// CONTROLLER : AuthController
// Gestion de l'authentification
// ============================================================

import '../models/user.dart';
import 'database_controller.dart';

class AuthController {
  static User? currentUser;

  // Validation email simple
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w.-]+@[\w.-]+\.\w+$').hasMatch(email);
  }

  // Validation mot de passe (min 6 chars)
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Inscription
  static Future<String?> register(String name, String email, String password) async {
    if (name.trim().isEmpty) return 'Le nom est requis';
    if (!isValidEmail(email)) return 'Email invalide';
    if (!isValidPassword(password)) return 'Mot de passe trop court (min. 6 caractères)';

    final exists = await DatabaseController.emailExists(email);
    if (exists) return 'Cet email est déjà utilisé';

    final user = User(name: name.trim(), email: email, password: password);
    final id = await DatabaseController.insertUser(user);
    if (id <= 0) return 'Erreur lors de l\'inscription';

    currentUser = user..id = id;
    return null; // null = succès
  }

  // Connexion
  static Future<String?> login(String email, String password) async {
    if (!isValidEmail(email)) return 'Email invalide';
    if (password.isEmpty) return 'Mot de passe requis';

    final user = await DatabaseController.getUser(email, password);
    if (user == null) return 'Email ou mot de passe incorrect';

    currentUser = user;
    return null; // null = succès
  }

  // Déconnexion
  static void logout() {
    currentUser = null;
  }
}
