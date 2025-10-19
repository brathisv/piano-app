import 'package:flutter/material.dart';
import '../widgets/piano_keyboard.dart';
import '../models/level_model.dart';

class LessonScreen extends StatefulWidget {
  final LevelModel level;

  const LessonScreen({required this.level});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int currentLesson = 0;
  bool showSuccess = false;

  void onNotePlayed(String note) {
    final expected = widget.level.lessons[currentLesson].notes.first;
    if (note == expected) {
      setState(() => showSuccess = true);
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          showSuccess = false;
          currentLesson++;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.level.lessons[currentLesson];

    return Scaffold(
      appBar: AppBar(title: Text(widget.level.title)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            lesson.name,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text("Tap the key: ${lesson.notes.first}"),
          Expanded(child: PianoKeyboard(onNotePlayed: onNotePlayed)),
          if (showSuccess)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("✅ Correct!", style: TextStyle(color: Colors.green, fontSize: 20)),
            ),
        ],
      ),
    );
  }
}
