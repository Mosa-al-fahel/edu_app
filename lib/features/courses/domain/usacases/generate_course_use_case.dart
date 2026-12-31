import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class GenerateCourseUseCase {
  final CoursesRepository _coursesRepository;
  GenerateCourseUseCase(this._coursesRepository);
  Future<ResponseResult<CourseEntity>> call(String promptText) async {
    final response = await _coursesRepository.generateCourse(promptText);
    switch (response) {
      case SuccessResult(data: var data):  
        await _coursesRepository.saveCourse(data);
        await _coursesRepository.saveMessages(
          promptText,
          response.data.name ?? "unavailale data",
        );
      // ignore: unused_local_variable
      case FailureResult(errorMessage: var error):
        await _coursesRepository.saveMessages(promptText, error);
        break;
    }
    return response;
  }
}
 