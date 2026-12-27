import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/widgets/send_engine.dart';
import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:edu_app/features/courses/presentation/widgets/appbar.dart';
import 'package:edu_app/features/courses/presentation/widgets/bloc_builders/chat_messages_history_bloc_builder.dart';
import 'package:edu_app/features/courses/presentation/widgets/drawer/courses_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoursesEngine extends StatelessWidget {
  const CoursesEngine({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CoursesCubit>();
    return Scaffold(
      appBar: xAppBar(),
      drawer: CoursesDrawer(),
      onDrawerChanged: (_) => cubit.loadCourses(),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 6.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ChatMessagesHistoryBlocBuilder(), 
              SendPromptEngine(
                hint: 'what course are you looking for?',
                method: () => cubit.generateCourse(),
                textEditingController: cubit.textEditingController,
              ),
              verticalSpaces(8),
            ],
          ), 
        ),
      ),
    );
  }
}
