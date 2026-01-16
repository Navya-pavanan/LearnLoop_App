import 'package:flutter/material.dart';
import 'video_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LearnLoop Dashboard")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          topicTile(context, "Operating Systems"),
          topicTile(context, "DBMS"),
          topicTile(context, "Data Structures"),
        ],
      ),
    );
  }

  Widget topicTile(BuildContext context, String topic) {
    return Card(
      child: ListTile(
        title: Text(topic),
        trailing: const Icon(Icons.play_arrow),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VideoPage(topic: topic),
            ),
          );
        },
      ),
    );
  }
}
