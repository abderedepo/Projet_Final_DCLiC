class Note {
  int? id;
  String title;
  String content;
  String status; // nouveau champ
  DateTime createdAt;

  Note({
    this.id,
    required this.title,
    required this.content,
    this.status = 'En cours', // valeur par défaut
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static Note fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      title: map['title'],
      content: map['content'],
      status: map['status'] ?? 'En cours',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
