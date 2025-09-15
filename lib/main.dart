// lib/main.dart
import 'package:flutter/material.dart';
import 'package:stateless_lab_exam/student_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stateless Lab Exam',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const StudentDashboard(),
    );
  }
}
