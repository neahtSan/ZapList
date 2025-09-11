import 'package:flutter/material.dart';
import 'package:june/june.dart';
import '../state/task_store.dart';
import '../widgets/task_card.dart';
import '../widgets/add_task.dart';
import 'task_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      builder: (store) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('ZapList', style: TextStyle(fontWeight: FontWeight.w800)),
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
              _FilterChips(store: store),
              Expanded(
                child: ListView.builder(
                  itemCount: store.visible.length,
                  itemBuilder: (context, i) {
                    final t = store.visible[i];
                    return TaskCard(
                      task: t,
                      onTap: () {
                        store.select(t.id); // share via June
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const TaskDetailPage()),
                        );
                      },
                      onToggle: () => store.toggle(t.id),
                      onDelete: () => store.delete(t.id),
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
                  June.getState(() => TaskStore()).add(title, notes);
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

class _FilterChips extends StatelessWidget {
  final TaskStore store;
  const _FilterChips({required this.store});

  @override
  Widget build(BuildContext context) {
    Chip _chip(String label, TaskFilter f) => Chip(
      label: Text(label),
      backgroundColor: store.filter == f ? Theme.of(context).colorScheme.tertiaryContainer : null,
      side: BorderSide.none,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        GestureDetector(onTap: () => store.setFilter(TaskFilter.all), child: _chip('All', TaskFilter.all)),
        const SizedBox(width: 8),
        GestureDetector(onTap: () => store.setFilter(TaskFilter.active), child: _chip('Active', TaskFilter.active)),
        const SizedBox(width: 8),
        GestureDetector(onTap: () => store.setFilter(TaskFilter.completed), child: _chip('Completed', TaskFilter.completed)),
      ]),
    );
  }
}
