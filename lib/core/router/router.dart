import 'package:edu_app/core/di/dependency_injection.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/chat_helper/presentation/screens/chat_helper.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:edu_app/features/courses/presentation/screen/course_details.dart';
import 'package:edu_app/features/courses/presentation/screen/courses_engine.dart';
import 'package:edu_app/features/courses/presentation/widgets/bloc_builders/stored_courses_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route getRouts(RouteSettings setting) {
    switch (setting.name) {
      case AppRouts.chatHelper:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) {
              return dI<ChatHelperCubit>()..getChatHistory();
            },
            child: const ChatHelper(),
          ),
        );
      case AppRouts.courses:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => dI<CoursesCubit>()..loadChatHistory(),

            child: const CoursesEngine(),
          ),
        );
      case AppRouts.coursesList:
        final cubit = setting.arguments as CoursesCubit;
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: cubit,
            child: StoredCoursesBlocBuilder(),
          ),
        );
      case AppRouts.courseDetails:
        final args = setting.arguments as Map<String, dynamic>;
        final course = args['course'] as CourseEntity;
        final cubit = args['cubit'] as CoursesCubit;
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: cubit,
            child: CourseDetailsPage(course: course),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: ((context) =>
              Scaffold(body: Center(child: Text('no route')))),
        );
    }
  }
}
