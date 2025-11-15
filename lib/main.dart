import 'package:flutter/material.dart';
import 'pages/splash_page.dart';
import 'utils/theme.dart';

void main() {
  runApp(const MesNotesApp());
}

class MesNotesApp extends StatelessWidget {
  const MesNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes Notes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, //  Utilisation du thème global
      home: const SplashScreen(),
    );
  }
}
