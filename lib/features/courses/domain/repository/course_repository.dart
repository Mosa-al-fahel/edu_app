import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';

abstract class CoursesRepository {
  Future<ResponseResult<CourseEntity>> generateCourse(String prompText);
  Future<ResponseResult<void>> saveCourse(CourseEntity course);
  Future<ResponseResult<void>> deleteCourse(String courseName);
  Future<ResponseResult<List<CourseEntity>>> getMyCourses();
  Future<ResponseResult<void>> saveMessages(String promptText, String response);
  Future<ResponseResult<List<ChatMessagesEntity>>> getChatHistory();
}
