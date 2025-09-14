import 'package:flutter/material.dart';
import 'package:june/june.dart';
import 'package:uuid/uuid.dart';

import 'package:app/feature/task_detail/presentation/page/task_detail_page.dart';
import '../widget/add_task.dart' show AddTaskDialog; // ensure this exports the dialog
import '../widget/task_card.dart';
import 'package:app/feature/home/domain/model/task_model.dart';

enum TaskFilter { all, active, completed }

// ===== State (owned by Home) =====
class TaskStore extends JuneState {
  final _uuid = const Uuid();

  List<Task> tasks = [];
  TaskFilter filter = TaskFilter.all;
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

  Task? get selected =>
      tasks.where((t) => t.id == selectedTaskId).cast<Task?>().firstOrNull;

  void setFilter(TaskFilter f) { filter = f; setState(); }
  void select(String id) { selectedTaskId = id; setState(); }

  void toggle(String id) {
    tasks = tasks.map((t) => t.id == id ? t.copyWith(completed: !t.completed) : t).toList();
    setState();
  }

  void add(String title, String? notes) {
    final t = Task(id: _uuid.v4(), title: title, notes: notes, createdAt: DateTime.now());
    tasks = [t, ...tasks];
    setState();
  }

  void edit(String id, {String? title, String? notes, bool? completed}) {
    tasks = tasks.map((t) => t.id == id ? t.copyWith(title: title, notes: notes, completed: completed) : t).toList();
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Share the same store across pages via tag
  static const tasksTag = 'tasks';

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: tasksTag,
      builder: (store) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'ZapList',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
              const SizedBox(width: 4),
              PopupMenuButton(
                itemBuilder: (c) => const [
                  PopupMenuItem(value: 'about', child: Text('About')),
                ],
              ),
            ],
          ),
          body: Column(
            children: [
              const SizedBox(height: 8),
              _FilterChips(tag: tasksTag),
              Expanded(
                child: ListView.builder(
                  itemCount: store.visible.length,
                  itemBuilder: (context, i) {  // use context here
                    final t = store.visible[i];
                    return TaskCard(
                      tag: tasksTag,
                      taskId: t.id,
                      onTap: () {
                        store.select(t.id);
                        Navigator.push(
                          context,  // pass the real BuildContext
                          MaterialPageRoute(
                            builder: (_) => const TaskDetailPage(tag: tasksTag),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AddTaskDialog(
                onSubmit: (title, notes) {
                  // IMPORTANT: use the same tag or you'll create a new store
                  June.getState(() => TaskStore(), tag: tasksTag).add(title, notes);
                },
              ),
            ),
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}

// === Chips with the old “tertiaryContainer when active” styling ===
class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.tag});
  final String tag;

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: tag,
      builder: (store) {
        Chip chip(String label, TaskFilter f) => Chip(
              label: Text(label),
              backgroundColor: store.filter == f
                  ? Theme.of(context).colorScheme.tertiaryContainer
                  : null,
              side: BorderSide.none,
            );

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => store.setFilter(TaskFilter.all),
                child: chip('All', TaskFilter.all),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => store.setFilter(TaskFilter.active),
                child: chip('Active', TaskFilter.active),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => store.setFilter(TaskFilter.completed),
                child: chip('Completed', TaskFilter.completed),
              ),
            ],
          ),
        );
      },
    );
  }
}
