import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.count});

  final String text;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style:TextStyles.inkFont21Bold
        ),
        if (count != null) ...[
          horizontalSpaces(14),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.lightColor,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Text(
              '$count',
              style: TextStyles.primaryFont13Medum
              ),
          )
        ],
      ],
    );
  }
}