// lib/main.dart

import 'package:flutter/material.dart';
import 'widgets/task_card.dart';
import 'widgets/icon_label.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.blueGrey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
      ),
      home: const TaskListScreen(),
    );
  }
}

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _demoTasks = [
    Task(
      title: 'Prepare final project draft',
      description:
          'Prepare final project document with ERD',
      priority: TaskPriority.high,
      dueDate: 'End of the Month',
      assignee: 'Self',
    ),
    Task(
      title: 'Organize files',
      description:
          'Put files in an organized order.',
      priority: TaskPriority.medium,
      dueDate: 'This Week',
      assignee: 'Self',
    ),
    Task(
      title: 'Midterm Reviewer',
      description:
          'Create a reviewer for the midterm exam.',
      priority: TaskPriority.high,
      dueDate: 'End of this Week',
      assignee: 'Self',
    ),
    Task(
      title: 'Develop a task card app',
      description:
          'Develop a simple task card app with widgets using flutter.',
      priority: TaskPriority.medium,
      dueDate: 'today',
      assignee: 'Self',
    ),
    Task(
      title: 'Clean room',
      description:
          'Declutter unwanted things in the room',
      priority: TaskPriority.low,
      dueDate: 'This Week',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
      ),
      body: ListView.builder(
        itemCount: _demoTasks.length,
        itemBuilder: (context, index) {
          final task = _demoTasks[index];
          if (index == 0) {
            return ExpandableTaskCard(task: task);
          }
          return TaskCard(task: task);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTaskModal(context),
        label: const Text('New Task'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }

  void _showTaskModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Create a New Task',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                  controller: TextEditingController(
                    text: 'Weekly sync notes',
                  ),
                ),
                const SizedBox(height: 16),
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<TaskPriority>(
                  decoration: const InputDecoration(
                    labelText: 'Priority',
                    border: OutlineInputBorder(),
                  ),
                  value: TaskPriority.low,
                  items: TaskPriority.values
                      .map((priority) => DropdownMenuItem(
                            value: priority,
                            child: Text(priority.toString().split('.').last),
                          ))
                      .toList(),
                  onChanged: (value) {
                    
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('(UI-only) Task created'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Create'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}