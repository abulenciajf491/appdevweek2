// lib/widgets/task_card.dart

import 'package:flutter/material.dart';
import 'icon_label.dart';

enum TaskPriority { high, medium, low }

class Task {
  final String title;
  final String description;
  final TaskPriority priority;
  final String? dueDate;
  final String? assignee;

  Task({
    required this.title,
    required this.description,
    this.priority = TaskPriority.low,
    this.dueDate,
    this.assignee,
  });
}

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({Key? key, required this.task}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = switch (task.priority) {
      TaskPriority.high => Colors.red,
      TaskPriority.medium => Colors.orange,
      TaskPriority.low => Colors.blue,
    };

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(task.priority.toString().split('.').last),
                  backgroundColor: color.withOpacity(0.2),
                  labelStyle: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Tap to expand',
                  style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              task.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                if (task.dueDate != null)
                  IconLabel(
                    icon: Icons.access_time_filled,
                    label: task.dueDate!,
                    color: Colors.grey[700],
                  ),
                if (task.dueDate != null && task.assignee != null)
                  const SizedBox(width: 16),
                if (task.assignee != null)
                  IconLabel(
                    icon: Icons.person_rounded,
                    label: task.assignee!,
                    color: Colors.grey[700],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              task.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}

class ExpandableTaskCard extends StatefulWidget {
  final Task task;

  const ExpandableTaskCard({Key? key, required this.task}) : super(key: key);

  @override
  _ExpandableTaskCardState createState() => _ExpandableTaskCardState();
}

class _ExpandableTaskCardState extends State<ExpandableTaskCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final color = switch (widget.task.priority) {
      TaskPriority.high => Colors.red,
      TaskPriority.medium => Colors.orange,
      TaskPriority.low => Colors.blue,
    };

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Chip(
                    label: Text(widget.task.priority.toString().split('.').last),
                    backgroundColor: color.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(_isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.task.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (widget.task.dueDate != null)
                    IconLabel(
                      icon: Icons.access_time_filled,
                      label: widget.task.dueDate!,
                      color: Colors.grey[700],
                    ),
                  if (widget.task.dueDate != null && widget.task.assignee != null)
                    const SizedBox(width: 16),
                  if (widget.task.assignee != null)
                    IconLabel(
                      icon: Icons.person_rounded,
                      label: widget.task.assignee!,
                      color: Colors.grey[700],
                    ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: _isExpanded ? 1000 : 50),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      widget.task.description,
                      overflow: TextOverflow.fade,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}