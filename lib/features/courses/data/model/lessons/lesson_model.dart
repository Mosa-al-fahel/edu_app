import 'package:edu_app/features/courses/domain/entity/course_entity.dart';

class LessonModel extends LessonEntity {
  const LessonModel({
    super.title,
    super.article,
    super.episodeDone,
    super.links,
    super.number,
  });

  /// [number] is NOT read from the AI's JSON — it is not part of the
  /// schema, so it is passed in explicitly based on the lesson's
  /// position in the list (see CourseModel.fromJson).
  factory LessonModel.fromJson(
    Map<String, dynamic> json, {
    required int number,
  }) =>
      LessonModel(
        title: json['title'] as String? ?? "",
        article: json['article'] as String? ?? "",
        links: (json['links'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            [],
        number: number,
        episodeDone: false, // nothing is done yet right after generation
      );
}