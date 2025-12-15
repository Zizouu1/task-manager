import 'package:flutter/foundation.dart';

enum TaskStatus { pending, completed }

class Task {
  final String id;
  final String title;
  final String description;
  final String assigneeId;
  TaskStatus status;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.assigneeId,
    this.status = TaskStatus.pending,
  });
}
