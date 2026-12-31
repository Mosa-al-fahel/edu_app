import 'package:edu_app/core/themes/colors/app_colors.dart';
import 'package:edu_app/core/themes/text_styles.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/presentation/widgets/details_page/time_line_node.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LessonTile extends StatefulWidget {
  const LessonTile({
    super.key,
    required this.lesson,
    required this.number,
    required this.isLast,
    this.onpressed,
  });

  final LessonEntity lesson;
  final int number;
  final bool isLast;
  final void Function()? onpressed;

  @override
  State<LessonTile> createState() => _LessonTileState();
}

class _LessonTileState extends State<LessonTile> {
  bool _expanded = false;

  bool get _done => widget.lesson.episodeDone ?? false;
  String get _article => widget.lesson.article?.trim() ?? '';
  List<String> get _links => widget.lesson.links ?? const <String>[];
  bool get _hasDetails => _article.isNotEmpty || _links.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                TimelineNode(number: widget.number, done: _done),
                if (!widget.isLast)
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color: AppColors.secondaryColor,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: 13.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: _buildCard(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard() {
    return Material(
      color: const Color.fromARGB(255, 255, 255, 255),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22.r),
        side: BorderSide(
          color: _done ? AppColors.secondaryColor : AppColors.lightColor,
          width: 2.5.w,
        ),
      ),
      child: InkWell(
        onTap: _hasDetails
            ? () => setState(() => _expanded = !_expanded)
            : null,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: 18.h,
            left: 18.w,
            right: 18.w,
            top: 18.h,
          ),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.lesson.title ?? 'Lesson ${widget.number}',
                            style: TextStyles.lightGreyFont16Small.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            _done ? 'Completed' : 'Not completed yet',
                            style: TextStyle(
                              color: _done
                                  ? AppColors.primaryColor
                                  : AppColors.bodyTextsColor,
                              fontSize: 14.sp,
                              fontWeight: _done
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_hasDetails)
                      AnimatedRotation(
                        turns: _expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.primaryColor,
                        ),
                      ),
                  ],
                ),
                if (_expanded) _buildDetails(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Divider(height: 2.h, thickness: 2.5.r, color: AppColors.lightColor),
        SizedBox(height: 16.h),
        if (_article.isNotEmpty)
          Text(
            _article,
            style: TextStyles.bodyTextsFont15.copyWith(fontSize: 17.sp),
          ),
        if (_links.isNotEmpty) ...[
          SizedBox(height: 20.h),
          Text('Links', style: TextStyles.inkFont15Bold),
          SizedBox(height: 6.h),
          
           for (final link in _links) _LinkRow(link: link),
          
        ],
        SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _done ? null : widget.onpressed,
              icon: Icon(
                _done ? Icons.check_circle : Icons.check_circle_outline,
              ),
              label: Text(_done ? 'Completed' : 'Mark as done'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        Clipboard.setData(ClipboardData(text: link));
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(content: Text('Link copied')));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(Icons.link_rounded, size: 20.r, color: AppColors.primaryColor),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                link,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyles.primaryFont13Medum.copyWith(fontSize: 15.sp),
              ),
            ),
            SizedBox(width: 10.w),
            Icon(
              Icons.copy_rounded,
              size: 16.r,
              color: AppColors.bodyTextsColor,
            ),
          ],
        ),
      ),
    );
  }
}
