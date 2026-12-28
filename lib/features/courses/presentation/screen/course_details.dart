import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/about_course.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/details_app_bar.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/details_card.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/details_head.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/empty_lesson.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/section_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CourseDetailsPage extends StatelessWidget {
  const CourseDetailsPage({super.key, required this.course});
  final CourseEntity course;

  @override
  Widget build(BuildContext context) {
    final lessons = course.lessons ?? const <LessonEntity>[];
    final total = lessons.length;
    final doneCount = lessons.where((l) => l.episodeDone ?? false).length;
    final percent =
        (course.progress ??
                (total == 0 ? 0 : (doneCount * 100 / total).round()))
            .clamp(0, 100)
            .toInt();
    final about = course.article?.trim() ?? '';

    return Scaffold(
      backgroundColor: AppColors.backGroudRedSlight,
      appBar: detailsAppBar(context),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          DetailsHead(
            name: course.name ?? 'Untitled course',
            percent: percent,
            doneCount: doneCount,
            total: total,
            completed: course.courseDone ?? false,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 32.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (about.isNotEmpty) ...[
                  const SectionTitle('About this course'),
                  verticalSpaces(20),
                  AboutCard(text: about),
                  verticalSpaces(32),
                ],
                SectionTitle('Lessons', count: total),
                verticalSpaces(24),
                if (lessons.isEmpty)
                  const EmptyLessons()
                else
                  for (var i = 0; i < lessons.length; i++)
                    LessonTile(
                      lesson: lessons[i],
                      number: lessons[i].number ?? i + 1,
                      isLast: i == lessons.length - 1,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
