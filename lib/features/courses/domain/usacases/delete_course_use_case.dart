import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class DeleteCourseUseCase {
  final CoursesRepository _repo;
  DeleteCourseUseCase(this._repo);
  Future<ResponseResult<void>> call(String courseName) async =>
      await _repo.deleteCourse(courseName);
}
