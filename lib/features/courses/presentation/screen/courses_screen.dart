import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:edu_app/features/courses/presentation/widgets/bloc_builders/stored_courses_bloc_builder.dart';
import 'package:edu_app/features/courses/presentation/widgets/course_card.dart';
import 'package:edu_app/features/courses/presentation/widgets/course_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoursesScreen extends StatefulWidget {
  final List<CourseEntity> courses;
  final void Function(CourseEntity course)? callBack;

  const CoursesScreen({super.key, this.courses = const [], this.callBack});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  CourseFilter _filter = CourseFilter.all;

  @override
  Widget build(BuildContext context) {
    final List<CourseEntity> visible = widget.courses
        .where(_filter.matches)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child:StoredCoursesBlocListener(child:  ListView(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios),
                ),
                Text('My Courses', style: TextStyles.blackFont28Bold),
              ],
            ),
            SizedBox(height: 20.h),
            OverallProgress(courses: widget.courses),
            SizedBox(height: 20.h),
            Wrap(
              spacing: 12.w,
              children: [
                for (final f in CourseFilter.values)
                  ChoiceChip(
                    label: Text(f.label),
                    selected: _filter == f,
                    showCheckmark: false,

                    selectedColor: AppColors.primaryColor,
                    backgroundColor: AppColors.lightColor,
                    shape: StadiumBorder(side: BorderSide(color: Colors.white)),
                    labelStyle: TextStyle(
                      color: _filter == f ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => setState(() {
                      _filter = f;
                    }),
                  ),
              ],
            ),
            SizedBox(height: 20.h),
            if (visible.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 40, horizontal: 40),
                child: Text(
                  'No courses yet',
                  textAlign: TextAlign.center,
                  style: TextStyles.lightGreyFont16Small,
                ),
              ),
            for (final course in visible) ...[
              CourseCard(
                course: course,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRouts.courseDetails,
                  arguments: {'course':course, 'cubit':context.read<CoursesCubit>()},
                  
                ), onDelete: ()=> context.read<CoursesCubit>().deleteCourse(course.name!),
              ),
              SizedBox(height: 14.h),
            ],
           ],
        ))
      ),
    );
  }
}
