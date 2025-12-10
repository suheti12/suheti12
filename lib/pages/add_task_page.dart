import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskPage extends StatefulWidget {
  @override
  _AddTaskPageState createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  TextEditingController titleCtrl = TextEditingController();
  TextEditingController descCtrl = TextEditingController();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Tugas")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: "Judul Tugas"),
            ),
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(labelText: "Deskripsi"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Pilih Tanggal"),
              onPressed: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                  initialDate: DateTime.now(),
                );
                if (picked != null) selectedDate = picked;
                setState(() {});
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Simpan"),
              onPressed: () {
                if (titleCtrl.text.isNotEmpty) {
                  Navigator.pop(
                    context,
                    Task(
                      title: titleCtrl.text,
                      description: descCtrl.text,
                      date: selectedDate,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
