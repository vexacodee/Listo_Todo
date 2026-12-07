import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/utils/task_format.dart';

class WeekDayStrip extends StatelessWidget {
  const WeekDayStrip({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final DateTime selected;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final start = startOfWeek(selected);

    return Row(
      children: [
        for (var index = 0; index < 7; index++)
          Expanded(
            child: _DayCell(
              date: start.add(Duration(days: index)),
              selected: isSameDay(start.add(Duration(days: index)), selected),
              onTap: () =>
                  onChanged(dateOnly(start.add(Duration(days: index)))),
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.selected,
    required this.onTap,
  });

  final DateTime date;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.white : AppColors.grey;

    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 40.w,
          height: 64.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                weekDayLabels[date.weekday - 1],
                style: AppTextStyles.largeTitle10.copyWith(color: color),
              ),
              SizedBox(height: 8.h),
              Text(
                date.day.toString().padLeft(2, '0'),
                style: AppTextStyles.boldTitle14.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
