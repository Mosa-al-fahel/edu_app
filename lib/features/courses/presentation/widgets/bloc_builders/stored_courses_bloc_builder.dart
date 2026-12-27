import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:edu_app/features/courses/presentation/screen/courses_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StoredCoursesBlocBuilder extends StatelessWidget {
  const StoredCoursesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        return CoursesScreen(courses: state.storedCourses);
      },
    );
  }
}
