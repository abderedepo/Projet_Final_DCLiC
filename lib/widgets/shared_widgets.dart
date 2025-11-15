import 'package:flutter/material.dart';

// --- Header avec logo et titre ---
class HeaderSection extends StatelessWidget {
  final String title;
  const HeaderSection({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
            ],
          ),
          child: Image.asset('assets/images/logo.png', width: 60),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black26)
            ],
          ),
        ),
      ],
    );
  }
}

// --- Illustration ---
class IllustrationSection extends StatelessWidget {
  const IllustrationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        'assets/images/illustration.png',
        width: double.infinity,
        height: 160,
        fit: BoxFit.cover,
      ),
    );
  }
}
