import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

PreferredSizeWidget detailsAppBar(BuildContext context) => AppBar(
  backgroundColor: AppColors.primaryColor,
  foregroundColor: Colors.white,
  elevation: 0,
  scrolledUnderElevation: 0,
  leading: IconButton(
    onPressed: () => Navigator.of(context).pop(),
    icon: Icon(Icons.arrow_back_ios, size: 30.r),
  ),
  systemOverlayStyle: SystemUiOverlayStyle.light,
);
