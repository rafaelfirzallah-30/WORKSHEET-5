import 'package:flutter/material.dart';
import 'core/student_identity.dart';
import 'stages/tahap_01_responsive_problem.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Worksheet 5 - $studentId',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1565C0),
        useMaterial3: true,
      ),
      home: const Tahap01ResponsiveProblemPage(),
    );
  }
}
