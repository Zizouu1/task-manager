import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../models/user_model.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final User?
  assignee; // Optional, might be useful for admin to see who it's assigned to
  final VoidCallback? onDelete;
  final ValueChanged<bool?>? onStatusChanged;
  final bool isAdmin;

  const TaskTile({
    super.key,
    required this.task,
    this.assignee,
    this.onDelete,
    this.onStatusChanged,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.status == TaskStatus.completed
                ? TextDecoration.lineThrough
                : null,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(task.description),
            if (assignee != null)
              Text(
                'Assigned to: ${assignee!.name}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isAdmin)
              Checkbox(
                value: task.status == TaskStatus.completed,
                onChanged: onStatusChanged,
              ),
            if (isAdmin)
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}
