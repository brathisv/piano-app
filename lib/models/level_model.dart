import 'lesson_model.dart';

class LevelModel {
  final String title;
  final String description;
  final List<LessonModel> lessons;

  const LevelModel({
    required this.title,
    required this.description,
    required this.lessons,
  });

  @override
  String toString() => 'LevelModel(title: $title)';
}
