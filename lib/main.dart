import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const LearnLoopApp());
}

class LearnLoopApp extends StatelessWidget {
  const LearnLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LearnLoop',
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(),
    );
  }
}
