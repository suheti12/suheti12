import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/add_task_page.dart';
import 'pages/task_detail_page.dart';
import 'pages/completed_page.dart';
import 'pages/settings_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => HomePage(),
  '/add-task': (context) => AddTaskPage(),
  '/detail-task': (context) => TaskDetailPage(),
  '/completed': (context) => CompletedPage(),
  '/settings': (context) => SettingsPage(),
};

