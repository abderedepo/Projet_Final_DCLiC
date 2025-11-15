import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String keyEmail = 'email';
  static const String keyPassword = 'password';
  static const String keyUsername = 'username'; // ✅ sauvegarde du nom
  static const String keyLoggedIn = 'logged_in';

  // ✅ Inscription : sauvegarde email + mot de passe + nom
  Future<bool> register(String email, String password, String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyEmail, email);
    await prefs.setString(keyPassword, password);
    await prefs.setString(keyUsername, username);
    await prefs.setBool(keyLoggedIn, true);
    return true;
  }

  // ✅ Connexion : vérifie les infos + sauvegarde session
  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? savedEmail = prefs.getString(keyEmail);
    String? savedPassword = prefs.getString(keyPassword);

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool(keyLoggedIn, true); // ✅ session active
      return true;
    }
    return false;
  }

  // ✅ Vérifie si l'utilisateur est connecté
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLoggedIn) ?? false;
  }

  // ✅ Récupérer le nom de l'utilisateur
  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUsername);
  }

  // ✅ Récupérer l'email si besoin
  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyEmail);
  }

  // ✅ Déconnexion : uniquement supprimer les infos login
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyLoggedIn, false);
  }
}
