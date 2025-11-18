import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final bool done;
  final ValueChanged<bool> onChanged;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.title,
    required this.done,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Checkbox(
          value: done,
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
        ),
        title: Text(title, style: TextStyle(decoration: done ? TextDecoration.lineThrough : TextDecoration.none)),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
