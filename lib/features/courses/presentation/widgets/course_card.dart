import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    required this.onTap,
   required this.onDelete,
  });

  final CourseEntity course;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final count = course.totalLessons;
    final status = course.isDone
        ? 'Completed'
        : course.isInProgress
        ? '${(course.progressValue * 100).round()}%'
        : 'Not started';

    return Dismissible(
      key: ValueKey(course.name),
      direction: DismissDirection.endToStart,  
      confirmDismiss: (_) async {
        final confirmed = await _confirmDelete(context);
        if (confirmed) onDelete();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(28.r),
        ),
        child: Icon(Icons.delete_outline, color: Colors.white, size: 35.r),
      ),
      child: Material(
        color: const Color.fromARGB(255, 250, 255, 254),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28.r),
          side: const BorderSide(color: Color.fromARGB(255, 248, 236, 236)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
            child: Row(
              children: [
                Container(
                  width: 50.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: course.isDone
                        ? const Color(0xFFE2F4EA)
                        : AppColors.lightColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Icon(
                    course.isDone ? Icons.check : Icons.menu_book_outlined,
                    color: course.isDone
                        ? Colors.green
                        : AppColors.secondaryColor,
                  ),
                ),
                horizontalSpaces(16.h),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.name ?? 'Untitled course',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.blackFont16Small.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (course.article?.isNotEmpty ?? false) ...[
                        const SizedBox(height: 4),
                        Text(
                          course.article!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.blackFont13Small,
                        ),
                      ],
                      verticalSpaces(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$count ${count == 1 ? 'lesson' : 'lessons'}',
                            style: TextStyles.blackFont13Small,
                          ),
                          Text(
                            status,
                            style: TextStyles.blackFont13medum.copyWith(
                              color: course.isDone || course.isInProgress
                                  ? AppColors.primaryColor
                                  : AppColors.boldGrey,
                            ),
                          ),
                        ],
                      ),
                      if (course.isInProgress) ...[
                        verticalSpaces(12),
                        LinearProgressIndicator(
                          value: course.progressValue,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(6),
                          color: AppColors.primaryColor,
                          backgroundColor: const Color(0xFFE8EAF2),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<bool> _confirmDelete(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete Course'),
      content: Text('Are you sure to Delete this course ?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('No'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Yes', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );

   return result ?? false;
}
}
