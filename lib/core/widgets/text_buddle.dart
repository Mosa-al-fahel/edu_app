import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/widgets/text_buddles.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildMessageItem(ChatMessagesEntity message) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      messageBuddle(text: message.prompt ?? "", amISender: true),
      if (message.aiResponse == null)
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          child: SizedBox(
            width: 20.w,
            height: 20.h,
            child: CircularProgressIndicator(
              strokeWidth: 2.w,
              color: AppColors.secondaryColor,
            ),
          ),
        )
      else
        messageBuddle(text: message.aiResponse!, amISender: false),
    ],
  );
}
