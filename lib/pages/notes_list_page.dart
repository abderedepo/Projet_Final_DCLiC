import 'package:flutter/material.dart';
import '../models/note.dart';
import '../db/database_helper.dart';
import 'edit_note_page.dart';
import 'view_note_page.dart';
import 'package:intl/intl.dart';

class NotesListPage extends StatefulWidget {
  const NotesListPage({super.key});

  @override
  State<NotesListPage> createState() => _NotesListPageState();
}

class _NotesListPageState extends State<NotesListPage> {
  static const Color mainColor = Color(0xFFF4511E);
  final db = DatabaseHelper.instance;
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final list = await db.getAllNotes();
    setState(() => notes = list);
  }

  Future<void> deleteNoteWithConfirmation(int index) async {
    final note = notes[index];
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Supprimer la note'),
        content: const Text('Voulez-vous vraiment supprimer cette note ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await db.deleteNote(note.id!);
      setState(() => notes.removeAt(index));
    }
  }

  Future<void> _showStatusPickerAndApply(int index) async {
    final note = notes[index];
    final newStatus = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: ['En cours', 'Terminé', 'Annulé']
            .map(
              (status) => ListTile(
                title: Text(status),
                onTap: () => Navigator.pop(context, status),
              ),
            )
            .toList(),
      ),
    );

    if (newStatus != null && newStatus != note.status) {
      note.status = newStatus;
      await db.updateNote(note);
      setState(() {});
    }
  }

  String formatDate(DateTime date) =>
      DateFormat('dd/MM/yyyy HH:mm').format(date);

  Color getStatusColor(String status) {
    switch (status) {
      case 'Terminé':
        return const Color(0xFF66BB6A);
      case 'Annulé':
        return const Color(0xFFEF5350);
      default:
        return const Color(0xFFFFA726); // En cours
    }
  }

  Widget _buildNoteCard(Note n, int index) {
    return Container(
      key: ValueKey(n.id),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITRE + ICONES
          Row(
            children: [
              Expanded(
                child: Text(
                  n.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.remove_red_eye, color: Colors.grey),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ViewNotePage(note: n)),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Color(0xFF42A5F5)),
                onPressed: () async {
                  final changed = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => EditNotePage(note: n)),
                  );
                  if (changed == true) loadNotes();
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => deleteNoteWithConfirmation(index),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // DATE
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                formatDate(n.createdAt),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // CONTENU
          Text(
            n.content,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),

          const SizedBox(height: 10),

          // STATUT en Chip (Option A: tap -> bottom sheet)
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => _showStatusPickerAndApply(index),
              child: Chip(
                label: Text(
                  n.status,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: getStatusColor(n.status),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      appBar: AppBar(
        title: const Text('Mes Notes'),
        backgroundColor: mainColor,
        elevation: 0,
      ),
      body: notes.isEmpty
          ? const Center(
              child: Text(
                "Aucune note pour le moment",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            )
          : ReorderableListView.builder(
              itemCount: notes.length,
              onReorder: (oldIndex, newIndex) async {
                if (newIndex > oldIndex) newIndex -= 1;
                final item = notes.removeAt(oldIndex);
                notes.insert(newIndex, item);
                setState(() {});
                // Si tu veux : mettre à jour l'ordre en base
              },
              itemBuilder: (context, index) {
                return _buildNoteCard(notes[index], index);
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(Icons.add, color: mainColor),
        onPressed: () async {
          final created = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditNotePage()),
          );
          if (created == true) loadNotes();
        },
      ),
    );
  }
}
