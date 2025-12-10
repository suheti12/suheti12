import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pengaturan")),
      body: Center(
        child: Text("Pengaturan Tema & Notifikasi"),
      ),
    );
  }
}
