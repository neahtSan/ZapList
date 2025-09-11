import 'package:flutter/material.dart';
import 'package:june/june.dart';
import '../state/task_store.dart';
import '../models/task.dart';

class TaskDetailPage extends StatelessWidget {
  const TaskDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      builder: (store) {
        final Task? t = store.selected;
        if (t == null) {
          return const Scaffold(body: Center(child: Text('Task not found')));
        }
        final titleCtrl = TextEditingController(text: t.title);
        final notesCtrl = TextEditingController(text: t.notes ?? '');

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () {
                  store.delete(t.id);
                  Navigator.pop(context);
                },
              )
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesCtrl,
                minLines: 4,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  hintText: 'Add notes...',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                value: t.completed,
                onChanged: (v) => store.edit(t.id, completed: v),
                title: const Text('Completed'),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  store.edit(t.id, title: titleCtrl.text.trim(), notes: notesCtrl.text.trim());
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
              const SizedBox(height: 12),
              Text('Created on ${_formatDate(t.createdAt)}', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        );
      },
    );
  }

  String _formatDate(DateTime d) =>
      '${_months[d.month]} ${d.day}, ${d.year}';
  String _truncate(String s) => s.length > 24 ? '${s.substring(0, 24)}…' : s;
  static const _months = [
    '', 'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
}
