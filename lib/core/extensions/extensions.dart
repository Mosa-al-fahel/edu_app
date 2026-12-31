import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ControllSpace on Widget {
  SizedBox verticalSpaces(double high) => SizedBox(height: high.h);
  SizedBox horizontalSpaces(double width) => SizedBox(width: width.w);
}

enum CourseFilter {
  all('All'),
  inProgress('In progress'),
  done('Completed');

  const CourseFilter(this.label);
  final String label;

  bool matches(CourseEntity c) => switch (this) {
    CourseFilter.all => true,
    CourseFilter.inProgress => c.isInProgress,
    CourseFilter.done => c.isDone,
  };
}

extension CourseEntityUi on CourseEntity {
  int get totalLessons => lessons?.length ?? 0;

  int get completedLessons =>
      lessons?.where((l) => l.episodeDone ?? false).length ?? 0;

  bool get isDone => totalLessons > 0 && completedLessons == totalLessons;

  double get progressValue =>
      totalLessons == 0 ? 0 : completedLessons / totalLessons;

  bool get isInProgress => !isDone && completedLessons > 0;
}
