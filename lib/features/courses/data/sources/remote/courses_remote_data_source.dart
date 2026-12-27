import 'dart:convert';

import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/features/courses/data/model/courses/course_model.dart';
import 'package:edu_app/features/courses/data/model/course_schema.dart';

class CoursesRemoteDataSource {
  final GeminiAi _aiModel;
  CoursesRemoteDataSource(this._aiModel);
  Future<CourseModel> getGeneratedCourses(String prompText) async {
    String instructionstext =
        'You are an expert course creator. Build a complete, well-organized course '
        'for the requested topic, with clear lessons ordered from basic to advanced. '
        'Write in the same language as the user request.give a response to be structured well at the schema i sent';
    final rawResposne = await _aiModel.generateSpecifiedRespone(
      prompText: prompText,
      responseSchema: courseSchema,
      systemInstructions: instructionstext,
    );
    final jsonCourse = jsonDecode(rawResposne) as Map<String, dynamic>;
    return CourseModel.fromJson(jsonCourse);
  }
}
