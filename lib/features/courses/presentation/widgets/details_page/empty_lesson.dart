import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';

class EmptyLessons extends StatelessWidget {
  const EmptyLessons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lightColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        'This course has no lessons yet.',
        style: TextStyles.primaryFont16weightMedum
      ),
    );
  }
}
