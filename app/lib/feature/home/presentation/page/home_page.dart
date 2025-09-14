import 'package:flutter/material.dart';
import 'package:june/june.dart';
import 'package:app/feature/task/presentation/page/task_detail_page.dart';
import '../widget/add_task.dart';
import '../widget/task_card.dart';
import 'package:app/feature/home/domain/model/task_model.dart';
import 'package:uuid/uuid.dart';

enum TaskFilter { all, active, completed }

// Your state class can stay here if you want it “owned” by Home.
// (You can also keep it in a shared file if you prefer.)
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

  // Use one tag to share the same TaskStore across widgets/pages.
  static const tasksTag = 'tasks';

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: tasksTag, // this creates/owns the instance for the home subtree
      builder: (store) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Tasks'),
            actions: [
              PopupMenuButton<TaskFilter>(
                onSelected: store.setFilter,
                itemBuilder: (_) => const [
                  PopupMenuItem(value: TaskFilter.all, child: Text('All')),
                  PopupMenuItem(value: TaskFilter.active, child: Text('Active')),
                  PopupMenuItem(value: TaskFilter.completed, child: Text('Completed')),
                ],
              )
            ],
          ),
          body: Column(
            children: [
              // AddTask uses the same store by re-binding with the same tag
              const AddTask(tag: tasksTag),
              Expanded(
                child: ListView.builder(
                  itemCount: store.visible.length,
                  itemBuilder: (_, i) {
                    final t = store.visible[i];
                    return TaskCard(
                      tag: tasksTag, // TaskCard binds itself; no props drilling
                      taskId: t.id,
                      onTap: () {
                        store.select(t.id);
                        Navigator.push(
                          context,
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
        );
      },
    );
  }
}
