import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/style.dart';

class TaskTopBar extends StatelessWidget {
  const TaskTopBar({super.key, required this.title, required this.dateLabel});

  final String title;
  final String dateLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            width: 36.w,
            height: 36.w,
            decoration: const BoxDecoration(
              color: AppColors.blackicons,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 16.sp,
              color: AppColors.white,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.boldTitle18.copyWith(height: 1.2),
          ),
        ),
        SizedBox(width: 8.w),
        Icon(Icons.calendar_today_outlined, size: 14.sp, color: AppColors.grey),
        SizedBox(width: 6.w),
        Text(
          dateLabel,
          style: AppTextStyles.largeTitle12.copyWith(color: AppColors.grey),
        ),
      ],
    );
  }
}
