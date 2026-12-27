import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

PreferredSizeWidget xAppBar() {
  return AppBar(
    backgroundColor: Colors.white,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.engineering_outlined, color: AppColors.boldGrey, size: 30.r),
        SizedBox(width: 8.w),
        Text('Course generator', style: TextStyles.blackFont20weightMedum),
      ],
    ),
  );
}
