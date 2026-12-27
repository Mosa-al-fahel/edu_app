import 'package:edu_app/core/themes/colors/app_colors.dart';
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
      bottomNavigationBar: BottomAppBar(
        color: AppColors.greyFillColor,
        height: 80.h,
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 15.w,
            vertical: 1.h,
          ),
          child: Container(
            height: 10.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              border: Border.all(color: AppColors.secondaryColor, width: 1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'undrestood, back to courses',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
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
             ],
          ),
        ),
      ),
    );
  }
}
