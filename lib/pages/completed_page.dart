import 'package:flutter/material.dart';
import '../models/task.dart';

class CompletedPage extends StatelessWidget {
  final List<Task> completedTasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tugas Selesai")),
      body: completedTasks.isEmpty
          ? Center(child: Text("Belum ada tugas selesai"))
          : ListView(
              children: completedTasks
                  .map(
                    (t) => ListTile(
                      title: Text(t.title),
                      trailing: Icon(Icons.check, color: Colors.green),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
