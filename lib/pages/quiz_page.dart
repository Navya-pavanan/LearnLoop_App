import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import 'analysis_page.dart';

class QuizPage extends StatefulWidget {
  final String topic;

  const QuizPage({super.key, required this.topic});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<dynamic> questions = [];
  bool loading = true;
  int index = 0;
  int score = 0;
  Set<String> weakSubTopics = {};
  /// Loads quiz questions from hard-coded data
  void loadQuiz() {
    questions = QuizData.quizzes[widget.topic] ?? [];
    loading = false;
  }

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }
void answerQuestion(int selectedIndex) {
  final correctIndex = questions[index]['correctAnswerIndex'];
  final subTopic = questions[index]['subTopic'];

  if (selectedIndex == correctIndex) {
    score++;
  } else {
    weakSubTopics.add(subTopic);
  }

  if (index < questions.length - 1) {
    setState(() {
      index++;
    });
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => AnalysisPage(
          score: score,
          total: questions.length,
          weakTopics: weakSubTopics.toList(),
        ),
      ),
    );
  }
}

  // void answerQuestion(int selectedIndex) {
  //   if (selectedIndex == questions[index]['correctAnswerIndex']) {
  //     score++;
  //   }

  //   if (index < questions.length - 1) {
  //     setState(() {
  //       index++;
  //     });
  //   } else {
  //     // Quiz finished → go to analysis page
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => AnalysisPage(
  //           score: score,
  //           total: questions.length,
  //         ),
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // Loading state
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // No questions for selected topic
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No questions available")),
      );
    }

    final currentQuestion = questions[index];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topic),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress
            Text(
              "Question ${index + 1} of ${questions.length}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Question text
            Text(
              currentQuestion['question'],
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),

            // Options
            ...List.generate(
              currentQuestion['options'].length,
              (i) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () => answerQuestion(i),
                  child: Text(currentQuestion['options'][i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
