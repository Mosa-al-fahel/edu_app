import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsHead extends StatelessWidget {
  const DetailsHead({
    super.key,
    required this.name,
    required this.percent,
    required this.doneCount,
    required this.total,
    required this.completed,
  });

  final String name;
  final int percent;
  final int doneCount;
  final int total;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (completed) ...[
            Container(
              padding:   EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightColor,
                borderRadius: BorderRadius.circular(22.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 16,
                    color: AppColors.primaryColor,
                  ),
                  verticalSpaces(8),
                  Text(
                    'Course completed',
                    style: TextStyles.primaryFont13Medum,
                  ),
                ],
              ),
            ),
            verticalSpaces(20),
          ],
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          verticalSpaces(30),
          Row(
            children: [
              Text(
                '$doneCount of $total lessons done',
                style: TextStyles.whitefont15small,
              ),
              const Spacer(),
              Text(
                '$percent%',
                style: TextStyles.whiteFont17Bold
              ),
            ],
          ),
          verticalSpaces(12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: percent / 100,
              minHeight: 10.h,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(AppColors.lightColor),
            ),
          ),
        ],
      ),
    );
  }
}
