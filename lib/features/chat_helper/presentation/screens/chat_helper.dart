import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/widgets/send_engine.dart';
import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/chat_helper/presentation/widgets/bloc_builder/chat_helper_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatHelper extends StatelessWidget {
  const ChatHelper({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatHelperCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ChatHelperBlocBuilder(),
              Form(
                key: cubit.formkey,
                child: SendPromptEngine(
                  hint: 'send a prompt',
                  method: () => cubit.sendpromptToHelp(),
                  textEditingController: cubit.textEditingController,
                ),
              ),
              verticalSpaces(8),
            ],
          ),
        ),
      ),
    );
  }
}
