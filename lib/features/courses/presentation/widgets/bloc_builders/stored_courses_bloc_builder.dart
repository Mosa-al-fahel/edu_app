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

class StoredCoursesBlocListener extends StatelessWidget {
  const StoredCoursesBlocListener({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CoursesCubit, CoursesState>(
      listenWhen: (previous, current) =>
          previous.coursesState != current.coursesState,
      listener: (context, state) {
        if (state.coursesState == CoursesStates.loading) {
          _showLoading(context);
        }
        if (state.coursesState == CoursesStates.success) {
          Navigator.pop(context);
        }

        if (state.coursesState == CoursesStates.failed) {
          Navigator.pop(context);

          _showError(state.coursesError ?? "error occured", context);
        }
      },
      child: child
    );
  }
}

// ignore: strict_top_level_inference
void _showLoading(BuildContext context) {
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false, // لا يغلق بالضغط على الشاشة
    builder: (_) => const PopScope(
      canPop: false, // لا يغلق بزر الرجوع
      child: Center(child: CircularProgressIndicator()),
    ),
  );

  Navigator.of(context, rootNavigator: true).push(route);
}

void _showError(String message, BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) => AlertDialog(
      title: const Text('deleting faild'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('ok'),
        ),
      ],
    ),
  );
}
