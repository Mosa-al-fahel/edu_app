import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/extensions/extensions.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SendPromptEngine extends StatelessWidget {
  final TextEditingController textEditingController;
  final String? hint;
  final void Function() method;
  const SendPromptEngine({
    super.key,
    this.hint,
    required this.method,
    required this.textEditingController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: textEditingController,

            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 12.h,
                horizontal: 10.w,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.r),
                borderSide: BorderSide(
                  color: AppColors.lightergrey,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.r),
                borderSide: BorderSide(
                  color: AppColors.secondaryColor,
                  width: 1.5,
                ),
              ),
              fillColor: AppColors.greyFillColor,
              hintText: hint,
              hintStyle: TextStyles.hintTextStyle,
              filled: true,
            ),
          ),
        ),
        verticalSpaces(6),
        GestureDetector(
          onTap: method,
          child: Icon(
            Icons.send,
            color: const Color.fromARGB(255, 158, 3, 55),
            size: 34.r,
          ),
        ),
      ],
    );
  }
}
