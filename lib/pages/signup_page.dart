import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import '../widgets/shared_widgets.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  final usernameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  final _auth = AuthService();
  String? error;
  String? success;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  static const Color mainColor = Color(
    0xFFF4511E,
  ); // couleur principale HomePage

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    usernameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> register() async {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text.trim();
    final confirm = confirmCtrl.text.trim();
    final username = usernameCtrl.text.trim();

    if ([email, pass, confirm, username].any((e) => e.isEmpty)) {
      setState(() {
        error = "Tous les champs sont obligatoires";
        success = null;
      });
      return;
    }

    if (pass != confirm) {
      setState(() {
        error = "Les mots de passe ne correspondent pas";
        success = null;
      });
      return;
    }

    final ok = await _auth.register(email, pass, username);
    if (!mounted) return;
    if (ok) {
      setState(() {
        success = "Inscription réussie ! Veuillez vous connecter.";
        error = null;
      });
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      });
    } else {
      setState(() {
        error = "Erreur lors de l'inscription";
        success = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [mainColor.withOpacity(0.9), mainColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),
                      const HeaderSection(title: "Inscription"),
                      const SizedBox(height: 16),
                      const IllustrationSection(),
                      const SizedBox(height: 24),
                      _SignUpFormSection(
                        usernameCtrl: usernameCtrl,
                        emailCtrl: emailCtrl,
                        passCtrl: passCtrl,
                        confirmCtrl: confirmCtrl,
                        onSubmit: register,
                        error: error,
                        success: success,
                        mainColor: mainColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignUpFormSection extends StatelessWidget {
  final TextEditingController usernameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final TextEditingController confirmCtrl;
  final VoidCallback onSubmit;
  final String? error;
  final String? success;
  final Color mainColor;

  const _SignUpFormSection({
    required this.usernameCtrl,
    required this.emailCtrl,
    required this.passCtrl,
    required this.confirmCtrl,
    required this.onSubmit,
    this.error,
    this.success,
    required this.mainColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.95),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: usernameCtrl,
              decoration: InputDecoration(
                labelText: "Nom",
                prefixIcon: Icon(Icons.person, color: mainColor),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(
                labelText: "E-mail",
                prefixIcon: Icon(Icons.email, color: mainColor),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Mot de passe",
                prefixIcon: Icon(Icons.lock, color: mainColor),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Confirmer le mot de passe",
                prefixIcon: Icon(Icons.lock_outline, color: mainColor),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: onSubmit,
                child: const Text("S'inscrire", textAlign: TextAlign.center),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              child: Text(
                "Déjà un compte ? Se connecter",
                textAlign: TextAlign.center,
                style: TextStyle(color: mainColor, fontWeight: FontWeight.bold),
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (success != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  success!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.green),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
