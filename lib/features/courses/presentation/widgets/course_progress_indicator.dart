import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OverallProgress extends StatelessWidget {
  const OverallProgress({super.key, required this.courses});

  final List<CourseEntity> courses;

  @override
  Widget build(BuildContext context) {
    final total = courses.fold(0, (sum, c) => sum + c.totalLessons);
    final done = courses.fold(0, (sum, c) => sum + c.completedLessons);
    final value = total == 0 ? 0.0 : done / total;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                'Overall progress',
                style: TextStyles.whitefont15small
                
              ),
              Text(
                '${(value * 100).round()}%',
                style:
              TextStyles.whiteFont28Bold
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: value,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
            color: AppColors.secondaryColor,
            backgroundColor: AppColors.secondaryColor,
          ),
          const SizedBox(height: 10),
          Text(
            '$done of $total lessons completed',
            style:  TextStyles.whiteFont13Small
          
          ),
        ],
      ),
    );
  }
}
