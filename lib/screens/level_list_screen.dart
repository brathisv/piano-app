import 'package:flutter/material.dart';
import '../data/lessons_data.dart';
import 'lesson_screen.dart';

class LevelListScreen extends StatelessWidget {
  const LevelListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = LessonsData.levels;

    return Scaffold(
      appBar: AppBar(title: Text('🎯 Choose Your Level')),
      body: ListView.builder(
        itemCount: levels.length,
        itemBuilder: (context, index) {
          final level = levels[index];
          return ListTile(
            title: Text(level.title),
            subtitle: Text(level.description),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LessonScreen(level: level),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
