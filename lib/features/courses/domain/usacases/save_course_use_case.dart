import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class SaveCourseUseCase {
  final CoursesRepository _coursesRepository;
  SaveCourseUseCase(this._coursesRepository);
  Future<ResponseResult<void>> call(CourseEntity course) async =>
      await _coursesRepository.saveCourse(course);
}
