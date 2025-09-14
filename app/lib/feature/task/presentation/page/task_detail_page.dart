import 'package:flutter/material.dart';
import 'package:june/june.dart';
import '../../../home/presentation/page/home_page.dart' show TaskStore;

class TaskDetailPage extends StatelessWidget {
  const TaskDetailPage({super.key, required this.tag});
  final String tag;

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: tag, // same tag = same TaskStore instance as HomePage
      builder: (store) {
        final t = store.selected;
        return Scaffold(
          appBar: AppBar(title: Text(t?.title ?? 'Task')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: t == null
                ? const Text('No task selected')
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Created: ${t.createdAt}'),
                      const SizedBox(height: 12),
                      Text(t.notes ?? '—'),
                      const Spacer(),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () => store.edit(t.id, completed: !(t.completed)),
                            child: Text(t.completed ? 'Mark active' : 'Mark done'),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () {
                              store.delete(t.id);
                              Navigator.pop(context);
                            },
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
