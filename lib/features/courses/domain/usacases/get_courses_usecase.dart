import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/repository/course_repository.dart';

class GetCoursesUsecase {
  final CoursesRepository _repo;
  GetCoursesUsecase(this._repo);
  Future<ResponseResult<List<CourseEntity>>> call() async =>
      await _repo.getMyCourses();
}
