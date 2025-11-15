import 'package:flutter/material.dart';
import '../models/note.dart';
import 'package:intl/intl.dart';

class ViewNotePage extends StatelessWidget {
  final Note note;

  const ViewNotePage({super.key, required this.note});

  String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  @override
  Widget build(BuildContext context) {
    const Color mainColor = Color(0xFFF4511E);

    return Scaffold(
      backgroundColor: mainColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Détails de la note"),
      ),

      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ------- Champ Titre -------
                  _whiteReadOnlyField(label: "Titre", text: note.title),

                  const SizedBox(height: 16),

                  // ------- Champ Date -------
                  _whiteReadOnlyField(
                    label: "Créée le",
                    text: formatDate(note.createdAt),
                  ),

                  const SizedBox(height: 16),

                  // ------- Champ Contenu -------
                  Expanded(
                    child: _whiteReadOnlyField(
                      label: "Contenu",
                      text: note.content,
                      expands: true,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ------- Statut -------
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Chip(
                      label: Text(
                        note.status,
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: note.status == 'Terminé'
                          ? const Color(0xFF66BB6A)
                          : note.status == 'Annulé'
                          ? const Color(0xFFEF5350)
                          : const Color(0xFFFFA726),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ------- Bouton Retour -------
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(0, 0, 0, 0.1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "OK",
                    style: TextStyle(
                      color: mainColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Widget réutilisable ----------
  Widget _whiteReadOnlyField({
    required String label,
    required String text,
    bool expands = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: TextEditingController(text: text),
        readOnly: true,
        maxLines: expands ? null : 1,
        expands: expands,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey[700],
            fontWeight: FontWeight.bold,
          ),
          border: InputBorder.none,
        ),
        style: const TextStyle(fontSize: 16, color: Colors.black87),
      ),
    );
  }
}
