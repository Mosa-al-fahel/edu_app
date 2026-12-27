import 'package:edu_app/features/courses/data/model/lessons/lesson_model.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';

class CourseModel extends CourseEntity {
  const CourseModel({
    super.article,
    super.courseDone,
    super.lessons,
    super.name,
    super.progress,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => CourseModel(
        name: json['name'] as String? ?? "",
        article: json['article'] as String? ?? "",
        lessons: (json['lessons'] as List<dynamic>?)
                ?.asMap()
                .entries
                .map(
                  (entry) => LessonModel.fromJson(
                    entry.value as Map<String, dynamic>,
                    number: entry.key + 1, // 1-based position in the list
                  ),
                )
                .toList() ??
            [],
        // Not part of the AI schema: these describe the learner's
        // progress, which does not exist yet right after generation.
        courseDone: false,
        progress: 0,
      );

  CourseEntity toEntity() => CourseEntity(
        article: article,
        lessons: lessons,
        name: name,
        progress: progress,
        courseDone: courseDone,
      );
}
