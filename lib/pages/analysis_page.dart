import 'package:flutter/material.dart';
import 'weak_topics_page.dart';

class AnalysisPage extends StatelessWidget {
  final int score;
  final int total;
  final List<String> weakTopics;

  const AnalysisPage({
    super.key,
    required this.score,
    required this.total,
    required this.weakTopics,
  });

  @override
  Widget build(BuildContext context) {
    final double percentage = (score / total) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Performance Analysis"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Score
            Text(
              "Score: $score / $total",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Percentage
            Text(
              "Accuracy: ${percentage.toStringAsFixed(1)}%",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            // View Weak Topics Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WeakTopicsPage(
                      weakTopics: weakTopics,
                    ),
                  ),
                );
              },
              child: const Text("View Weak Topics"),
            ),

            const SizedBox(height: 12),

            // Back to Home
            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Back to Dashboard"),
            ),
          ],
        ),
      ),
    );
  }
}
