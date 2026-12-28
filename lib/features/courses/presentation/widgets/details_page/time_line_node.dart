import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimelineNode extends StatelessWidget {
  const TimelineNode({super.key, required this.number, required this.done});

  final int number;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? AppColors.primaryColor : AppColors.lightColor,
        border: Border.all(
          color: done ? AppColors.primaryColor : AppColors.secondaryColor,
          width: 2.w,
        ),
      ),
      child: done
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
          : Text(
              '$number',
              style: TextStyles.primaryFont16weightMedum
            ),
    );
  }
}
