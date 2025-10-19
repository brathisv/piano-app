import '../models/level_model.dart';
import '../models/lesson_model.dart';

class LessonsData {
  static final levels = [
    LevelModel(
      title: "Level 1: Meet the Notes",
      description: "Learn C, D, E, F, G",
      lessons: [
        LessonModel(name: "Note C", notes: ["C"]),
        LessonModel(name: "Note D", notes: ["D"]),
        LessonModel(name: "Note E", notes: ["E"]),
      ],
    ),
  ];
}
