import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/utils/task_format.dart';

class TimeBox extends StatelessWidget {
  const TimeBox({
    super.key,
    required this.label,
    required this.time,
    this.onTap,
  });

  final String label;
  final TimeOfDay time;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.blackicons,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyles.largeTitle12.copyWith(color: AppColors.grey),
            ),
            SizedBox(height: 8.h),
            Text(formatClock(time), style: AppTextStyles.boldTitle14),
          ],
        ),
      ),
    );
  }
}
