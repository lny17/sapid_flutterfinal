import 'package:flutter/material.dart';
import '../widgets/task_card.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Map<String, dynamic>> tasks = [
    {"title": "Finish Activity 1", "done": false},
    {"title": "Review for quiz", "done": true},
  ];

  final TextEditingController _textController = TextEditingController();

  void _addTask(String title) {
    setState(() {
      tasks.add({"title": title, "done": false});
    });
  }

  void _toggleTask(int index, bool newVal) {
    setState(() {
      tasks[index]['done'] = newVal;
    });
  }

  void _removeTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  Future<void> _showAddDialog() async {
    _textController.clear();
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Task'),
          content: TextField(
            controller: _textController,
            decoration: const InputDecoration(hintText: 'Task title'),
            autofocus: true,
            onSubmitted: (val) {
              if (val.trim().isNotEmpty) {
                _addTask(val.trim());
                Navigator.of(context).pop();
              }
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final text = _textController.text.trim();
                if (text.isNotEmpty) {
                  _addTask(text);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.task_alt, size: 28),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Tasks',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _showAddDialog,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Task'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: tasks.isEmpty
                  ? const Center(child: Text('No tasks yet. Add one!'))
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, idx) {
                        final t = tasks[idx];
                        return TaskCard(
                          title: t['title'] as String,
                          done: t['done'] as bool,
                          onChanged: (val) => _toggleTask(idx, val),
                          onDelete: () => _removeTask(idx),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: _showAddDialog,
      child: const Icon(Icons.add),
    ),
  );
}
}
