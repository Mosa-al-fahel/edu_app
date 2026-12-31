import 'package:edu_app/core/themes/text_styles.dart';
import 'package:edu_app/core/widgets/text_buddle.dart';

import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatMessagesHistoryBlocBuilder extends StatelessWidget {
  const ChatMessagesHistoryBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        
        switch (state.chatState) {
          
          case CoursesStates.loading:
            return Text('loading your old messages ...');
          case CoursesStates.success:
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
          case CoursesStates.empty:
            return Padding(
              padding: EdgeInsets.only(bottom: 15.h),
              child: Text(
                'pick a course to generate',
                style: TextStyles.bodyTextsFont15,
              ),
            );
          case CoursesStates.failed:
            return Text(state.chatError ?? "something went wrong");
          case CoursesStates.initial:
          return SizedBox.shrink();
        }
      },
    );
  }
}
