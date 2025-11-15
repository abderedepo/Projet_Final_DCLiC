import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import 'notes_list_page.dart';
import 'edit_note_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color mainColor = Color(0xFFF4511E);

  String username = "Utilisateur";
  final _auth = AuthService();

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final name = await _auth.getUsername();
    if (!mounted) return;
    if (name != null) setState(() => username = name);
  }

  Route _slideTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double size = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: mainColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 20), // Espace en haut
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Logo centré en haut
                    Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Image.asset('assets/images/logo.png', width: 80),
                    ),

                    // Bienvenue avec nom de l'utilisateur
                    Text(
                      "Bienvenue $username 👋",
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Illustration
                    Image.asset(
                      'assets/images/illustration.png',
                      width: double.infinity,
                      height: size * 0.25,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 30),

                    // Boutons principaux
                    _mainButton(
                      text: "Voir mes notes",
                      icon: Icons.notes,
                      width: 220, // largeur réduite
                      onTap: () {
                        Navigator.push(
                          context,
                          _slideTransition(const NotesListPage()),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    _mainButton(
                      text: "Ajouter une note",
                      icon: Icons.add,
                      width: 220, // largeur réduite
                      onTap: () {
                        Navigator.push(
                          context,
                          _slideTransition(const EditNotePage()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Bouton déconnexion en bas
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton.icon(
                onPressed: () async {
                  await _auth.logout();
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    _slideTransition(const LoginPage()),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "Déconnexion",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
    double width = 250, // largeur par défaut
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Ink(
        width: width, // applique la largeur ici
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              offset: const Offset(0, 4),
              color: Colors.black.withOpacity(0.2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: mainColor, size: 22),
              const SizedBox(width: 10),
              Text(
                text,
                style: TextStyle(
                    color: mainColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
