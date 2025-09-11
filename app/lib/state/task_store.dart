import 'package:june/june.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';

enum TaskFilter { all, active, completed }

class TaskStore extends JuneState {
  final _uuid = const Uuid();

  List<Task> tasks = [];

  TaskFilter filter = TaskFilter.all;

  /// when a card is tapped we store the selected id here, read it on detail page
  String? selectedTaskId;

  List<Task> get visible {
    switch (filter) {
      case TaskFilter.active:
        return tasks.where((t) => !t.completed).toList();
      case TaskFilter.completed:
        return tasks.where((t) => t.completed).toList();
      case TaskFilter.all:
        return tasks;
    }
  }

  Task? get selected => tasks.where((t) => t.id == selectedTaskId).cast<Task?>().firstOrNull;

  void setFilter(TaskFilter f) {
    filter = f;
    setState();
  }

  void select(String id) {
    selectedTaskId = id;
    setState();
  }

  void toggle(String id) {
    tasks = tasks
        .map((t) => t.id == id ? t.copyWith(completed: !t.completed) : t)
        .toList();
    setState();
  }

  void add(String title, String? notes) {
    final t = Task(
      id: _uuid.v4(), 
      title: title, 
      notes: notes,
      createdAt: DateTime.now());
    tasks = [t, ...tasks];
    setState();
  }

  void edit(String id, {String? title, String? notes, bool? completed}) {
    tasks = tasks
        .map((t) => t.id == id ? t.copyWith(title: title, notes: notes, completed: completed) : t)
        .toList();
    setState();
  }

  void delete(String id) {
    tasks = tasks.where((t) => t.id != id).toList();
    if (selectedTaskId == id) selectedTaskId = null;
    setState();
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
