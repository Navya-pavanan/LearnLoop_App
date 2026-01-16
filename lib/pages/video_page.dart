import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'quiz_page.dart';

class VideoPage extends StatefulWidget {
  final String topic;

  const VideoPage({super.key, required this.topic});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = YoutubePlayerController(
      initialVideoId: getVideoId(widget.topic),
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
  }

  String getVideoId(String topic) {
    switch (topic) {
      case "Operating Systems":
        return "roKf1bP6Z-8";
      case "DBMS":
        return "6Iu45VZGQDk";
      case "Data Structures":
        return "bum_19loj9A";
      default:
        return "roKf1bP6Z-8";
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.topic)),
      body: Column(
        children: [
          YoutubePlayer(controller: controller),
          const SizedBox(height: 20),
          ElevatedButton(
            child: const Text("Start Quiz"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuizPage(topic: widget.topic),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
