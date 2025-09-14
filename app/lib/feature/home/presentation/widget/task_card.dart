import 'package:flutter/material.dart';
import 'package:june/june.dart';
import 'package:app/feature/home/presentation/page/home_page.dart'
    show TaskStore;

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.tag,
    required this.taskId,
    this.onTap,
  });
  final String tag;
  final String taskId;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: tag, // bind to the same store instance
      builder: (store) {
        final task = store.tasks.firstWhere((t) => t.id == taskId);
        return Card(
          child: ListTile(
            title: Text(task.title),
            subtitle: Text(task.notes ?? ''),
            leading: Checkbox(
              value: task.completed,
              onChanged: (_) => store.toggle(task.id),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => store.delete(task.id),
            ),
            onTap: onTap,
          ),
        );
      },
    );
  }
}