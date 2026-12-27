import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:edu_app/features/courses/presentation/widgets/drawer/drawer_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoursesDrawer extends StatelessWidget {
  const CoursesDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      

      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        child: ListView(
          children: [
            verticalSpaces(24),
            drawerSections(
              title: 'courses',
              onTap: () => Navigator.pushNamed(
                context,
                AppRouts.coursesList,
                arguments: context.read<CoursesCubit>(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
