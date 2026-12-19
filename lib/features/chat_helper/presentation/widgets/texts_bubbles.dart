import 'package:edu_app/core/colors/app_colors.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildMessageItem(ChatMessagesEntity message) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _messageBuddle(text: message.prompt!, amISender: true),
      if (message.aiResponse == null)
        Padding(
          padding: EdgeInsets.all(8.r),
          child: SizedBox(
            width: 20.w,
            height: 20.h,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.secondaryColor,
            ),
          ),
        )
      else
        _messageBuddle(text: message.aiResponse!, amISender: false),
    ],
  );
}

Widget _messageBuddle({required String text, required bool amISender}) {
  return Align(
    alignment: amISender
        ? AlignmentGeometry.topRight
        : AlignmentGeometry.topLeft,
    child: Container(
      padding: EdgeInsets.all(6.dg),
      margin: EdgeInsets.symmetric(vertical: 4.h),
      constraints: BoxConstraints(maxWidth: 270.w),
      decoration: BoxDecoration(
        color: AppColors.lightColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Text(text),
    ),
  );
}
