import 'package:flutter/material.dart';
import 'package:june/june.dart';
import 'package:app/feature/home/presentation/page/home_page.dart' show TaskStore;

class AddTask extends StatefulWidget {
  const AddTask({super.key, required this.tag});
  final String tag;

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final _title = TextEditingController();
  final _notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return JuneBuilder(
      () => TaskStore(),
      tag: widget.tag,
      builder: (store) {
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _title,
                  decoration: const InputDecoration(hintText: 'Task title'),
                  onSubmitted: (_) => _submit(store),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => _submit(store),
              )
            ],
          ),
        );
      },
    );
  }

  void _submit(TaskStore store) {
    final title = _title.text.trim();
    final notes = _notes.text.trim().isEmpty ? null : _notes.text.trim();
    if (title.isEmpty) return;
    store.add(title, notes);
    _title.clear();
    _notes.clear();
  }
}
