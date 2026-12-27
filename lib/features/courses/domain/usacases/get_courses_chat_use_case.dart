import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class GetCoursesChatUseCase {
  final CoursesRepository _coursesRepository;
  GetCoursesChatUseCase(this._coursesRepository);
  Future<ResponseResult<List<ChatMessagesEntity>>> call() async =>
      await _coursesRepository.getChatHistory();
}
