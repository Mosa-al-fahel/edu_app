import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget messageBuddle({required String text, required bool amISender}) {
  return Align(
    alignment: amISender
        ? AlignmentGeometry.topRight
        : AlignmentGeometry.topLeft,
    child: Container(
      padding: EdgeInsets.all(8.dg),
      margin: EdgeInsets.symmetric(vertical: 4.h),
      constraints: BoxConstraints(maxWidth: 270.w),
      decoration: BoxDecoration(
        color: AppColors.lightColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Text(text, style: TextStyles.messageStyle),
    ),
  );
}
