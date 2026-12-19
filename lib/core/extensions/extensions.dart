import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ControllSpace on Widget {
  SizedBox verticalSpaces(double high) => SizedBox(height: high.h);
  SizedBox horizontalSpaces(double width) => SizedBox(width: width.w);
}
