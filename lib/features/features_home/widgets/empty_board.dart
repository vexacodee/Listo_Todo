import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/app_palette.dart';
import 'package:todolist/config/style.dart';

class EmptyBoard extends StatelessWidget {
  const EmptyBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
      decoration: BoxDecoration(
        color: AppColors.blackicons,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Container(
            width: 58.w,
            height: 58.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppPalette.brandGradient,
            ),
            child: Icon(
              Icons.check_rounded,
              color: AppColors.white,
              size: 30.sp,
            ),
          ),
          SizedBox(height: 14.h),
          Text('Your day is clear', style: AppTextStyles.boldTitle16),
          SizedBox(height: 8.h),
          Text(
            'Add a task when you are ready.\nIt stays on this device.',
            textAlign: TextAlign.center,
            style: AppTextStyles.largeTitle12.copyWith(
              color: AppColors.grey,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
