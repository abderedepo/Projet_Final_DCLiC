import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'dart:io';
import '../models/note.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _db;

  DatabaseHelper._init();

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB('notes.db');
    return _db!;
  }

  Future<Database> _initDB(String fileName) async {
    Directory dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, fileName);

    return await openDatabase(
      path,
      version: 2, // ⚡ incrémenté la version
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            status TEXT NOT NULL DEFAULT 'En cours',
            createdAt TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (database, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // Ajouter la colonne status si l'application avait déjà une base v1
          await database.execute(
              "ALTER TABLE notes ADD COLUMN status TEXT DEFAULT 'En cours'");
        }
      },
    );
  }

  Future<int> insertNote(Note note) async {
    final database = await db;
    return database.insert('notes', note.toMap());
  }

  Future<List<Note>> getAllNotes() async {
    final database = await db;
    final result = await database.query('notes', orderBy: 'createdAt DESC');
    return result.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> updateNote(Note note) async {
    final database = await db;
    return database.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int id) async {
    final database = await db;
    return database.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
