import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';

class CoursesLocalDataSource {
  final HiveServices<CourseEntity> _hiveServices;
  CoursesLocalDataSource(this._hiveServices);
  String boxName = 'coursesBoxB';
  Future<List<CourseEntity>> getCourses() async {
    final courses = await _hiveServices.getElements(boxName);
    return courses;
  }

  Future<void> saveCourse(CourseEntity element) async {
    await _hiveServices.putElement(boxName, element.name!, element);
  }

  Future<String> getElement(String elementKey) async {
    final course = await _hiveServices.getElement(boxName, elementKey);
    return course?.name ?? "";
  }

  Future<void> deleteElement(String elementKey) async {
    await _hiveServices.deleteElement(boxName, elementKey);
  }
}
