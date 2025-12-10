import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Task task = ModalRoute.of(context)!.settings.arguments as Task;

    return Scaffold(
      appBar: AppBar(title: Text("Detail Tugas")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Judul:", style: TextStyle(fontSize: 18)),
            Text(task.title, style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            Text("Deskripsi:", style: TextStyle(fontSize: 18)),
            Text(task.description, style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text("Tanggal:", style: TextStyle(fontSize: 18)),
            Text(task.date.toString()),
            SizedBox(height: 30),
            ElevatedButton(
              child: Text(task.isDone ? "Tugas Selesai" : "Tandai Selesai"),
              onPressed: () {
                task.isDone = true;
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
