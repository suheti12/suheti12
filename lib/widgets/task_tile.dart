import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;

  TaskTile({required this.task, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(task.title),
      subtitle: Text("${task.date}"),
      trailing: Icon(
        task.isDone ? Icons.check_circle : Icons.circle_outlined,
        color: task.isDone ? Colors.green : Colors.grey,
      ),
      onTap: onTap,
    );
  }
}
