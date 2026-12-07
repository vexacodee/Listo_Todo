import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/app_palette.dart';
import 'package:todolist/config/style.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key, required this.completed, required this.total});

  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : ((completed / total) * 100).round();
    final factor = total == 0 ? 0.0 : completed / total;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.blackicons,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Daily Task', style: AppTextStyles.boldTitle16),
          SizedBox(height: 8.h),
          Text(
            '$completed/$total Task Completed',
            style: AppTextStyles.largeTitle12.copyWith(color: AppColors.grey),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: SizedBox(
                    height: 8.h,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const ColoredBox(color: Color(0xff2E2E2E)),
                        FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: factor.clamp(0, 1),
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: AppPalette.brandGradient,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Text('$percent%', style: AppTextStyles.boldTitle12),
            ],
          ),
        ],
      ),
    );
  }
}
