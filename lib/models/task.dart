// ============================================================
// MODEL : Task
// ============================================================

class Task {
  int? id;
  String title;
  String description;
  bool isDone;
  String priority; // 'Haute', 'Moyenne', 'Basse'
  DateTime createdAt;

  Task({
    this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
    this.priority = 'Moyenne',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isDone': isDone ? 1 : 0,
      'priority': priority,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'] ?? '',
      isDone: map['isDone'] == 1,
      priority: map['priority'] ?? 'Moyenne',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
