import 'package:flutter/material.dart';
import 'package:june/june.dart';
import 'package:app/feature/home/presentation/page/home_page.dart' show TaskStore;

/// Inline quick-add widget (title field + add button).
/// Uses the same June `tag` so it updates the shared TaskStore.
class AddTask extends StatefulWidget {
  const AddTask({super.key, required this.tag});
  final String tag;

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  final _title = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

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
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    hintText: 'Task title',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _quickSubmit(store),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: 'Add quickly',
                icon: const Icon(Icons.check),
                onPressed: () => _quickSubmit(store),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: 'Add with notes…',
                icon: const Icon(Icons.add),
                onPressed: () async {
                  // Open the dialog prefilled with the typed title
                  final created = await showDialog<bool>(
                    context: context,
                    builder: (_) => AddTaskDialog(
                      initialTitle: _title.text.trim().isEmpty ? null : _title.text.trim(),
                      onSubmit: (title, notes) =>
                          June.getState(() => TaskStore(), tag: widget.tag).add(title, notes),
                    ),
                  );
                  if (created == true) _title.clear();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _quickSubmit(TaskStore store) {
    final title = _title.text.trim();
    if (title.isEmpty) return;
    store.add(title, null);
    _title.clear();
  }
}

/// Dialog version (matches the old “add task” UX with Title + Notes + Save)
class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({
    super.key,
    required this.onSubmit,
    this.initialTitle,
  });

  final void Function(String title, String? note) onSubmit;
  final String? initialTitle;

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  late final TextEditingController _title =
      TextEditingController(text: widget.initialTitle ?? '');
  final TextEditingController _notes = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _title,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Title',
              floatingLabelBehavior: FloatingLabelBehavior.always,
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'Notes',
              hintText: 'Add notes…',
              floatingLabelBehavior: FloatingLabelBehavior.always,
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }

  void _submit() {
    final title = _title.text.trim();
    final notes = _notes.text.trim().isEmpty ? null : _notes.text.trim();
    if (title.isEmpty) return; // keep UX simple; no error text for now
    widget.onSubmit(title, notes);
    Navigator.pop(context, true);
  }
}
