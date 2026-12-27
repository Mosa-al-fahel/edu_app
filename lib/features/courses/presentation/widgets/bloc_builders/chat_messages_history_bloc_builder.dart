import 'package:edu_app/core/widgets/text_buddle.dart';

import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatMessagesHistoryBlocBuilder extends StatelessWidget {
  const ChatMessagesHistoryBlocBuilder({super.key});
// في generateCourse بعد الـ emit


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        switch (state.chatState) {
          case CoursesStates.loading:
            return Text('loading your old messages ...');
          case CoursesStates.success:
debugPrint('ui ${identityHashCode(context.read<CoursesCubit>())} '
    '${state.coursesState} ${state.storedCourses.length}');
            return Expanded(
              child: ListView.builder(
                reverse: true,
                itemCount: state.chatHistoryMessages.length,
                itemBuilder: ((context, index) {
                  final List reversed = state.chatHistoryMessages.reversed
                      .toList();
                  return buildMessageItem(reversed[index]);
                }),
              ),
            );
          case CoursesStates.failed:
            return Text(state.chatError ?? "something went wrong");
          case CoursesStates.initial:
          default:
            return SizedBox.shrink();
        }
      },
    );
  }
}
