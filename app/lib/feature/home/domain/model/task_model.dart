class Task {
  final String id;
  final String title;
  final String? notes;
  final DateTime createdAt;
  final bool completed;

  const Task({
    required this.id,
    required this.title,
    this.notes,
    required this.createdAt,
    this.completed = false,
  });

  Task copyWith({
    String? title,
    String? notes,
    bool? completed,
  }) =>
      Task(
        id: id,
        title: title ?? this.title,
        notes: notes ?? this.notes,
        createdAt: createdAt,
        completed: completed ?? this.completed,
      );
}
