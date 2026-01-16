import 'package:flutter/material.dart';

class WeakTopicsPage extends StatelessWidget {
  final List<String> weakTopics;

  const WeakTopicsPage({super.key, required this.weakTopics});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weak Topics")),
      body: weakTopics.isEmpty
          ? const Center(
              child: Text("🎉 No weak topics! Great job!"),
            )
          : ListView.builder(
              itemCount: weakTopics.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.warning, color: Colors.red),
                  title: Text(weakTopics[index]),
                );
              },
            ),
    );
  }
}

