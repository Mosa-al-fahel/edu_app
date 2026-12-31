import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/courses/data/model/courses/course_model.dart';
import 'package:edu_app/features/courses/data/sources/local/messages_local_data_source.dart';
import 'package:edu_app/features/courses/data/sources/remote/courses_remote_data_source.dart';
import 'package:edu_app/features/courses/data/sources/local/course_local_data_source.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class CoursesRepoImp extends CoursesRepository {
  final CoursesRemoteDataSource _coursesRemoteDataSource;
  final CoursesLocalDataSource _courseLocalDataSource;
  final CourseMessagesLocalDataSource _courseMessagesLocalDataSource;

  CoursesRepoImp({
    required this._coursesRemoteDataSource,
    required this._courseLocalDataSource,
    required this._courseMessagesLocalDataSource,
  });
  @override
  Future<ResponseResult<CourseEntity>> generateCourse(String promptText) async {
    try {
      final CourseModel aiResponse = await _coursesRemoteDataSource
          .getGeneratedCourses(promptText);
      final CourseEntity pureCourseEntity = aiResponse.toEntity();
      final verified = await _courseLocalDataSource.getElement(
        aiResponse.name ?? "",
      );
      if (aiResponse.name != verified) {
        return ResponseResult.success(pureCourseEntity);
      }
      return ResponseResult.failure('you have this course already');
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<void>> saveMessages(
    String promptText,
    String aiResponse,
  ) async {
    try {
      final ChatMessagesEntity storedMessage = ChatMessagesEntity(
        aiResponse: aiResponse,
        prompt: promptText,
        date: DateTime.now(),
      );
      await _courseMessagesLocalDataSource.saveMessage(storedMessage);
      return ResponseResult.success(null);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<List<ChatMessagesEntity>>> getChatHistory() async {
    try {
      final response = await _courseMessagesLocalDataSource
          .getCoursesChatHistory();
      return ResponseResult.success(response);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<List<CourseEntity>>> getMyCourses() async {
    try {
      final response = await _courseLocalDataSource.getCourses();
      return ResponseResult.success(response);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<void>> saveCourse(CourseEntity courseEntity) async {
    try {
      await _courseLocalDataSource.saveCourse(courseEntity);
      return ResponseResult.success(null);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<void>> deleteCourse(String courseName) async {
    try {
      await _courseLocalDataSource.deleteElement(courseName);
      return ResponseResult.success(null);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }
}
