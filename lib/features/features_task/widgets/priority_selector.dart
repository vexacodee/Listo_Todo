import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/app_palette.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/models/task_item.dart';

class PrioritySelector extends StatelessWidget {
  const PrioritySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final TaskPriority value;
  final ValueChanged<TaskPriority>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _PriorityChip(
          label: 'High',
          priority: TaskPriority.high,
          selected: value == TaskPriority.high,
          onTap: onChanged == null ? null : () => onChanged!(TaskPriority.high),
        ),
        SizedBox(width: 10.w),
        _PriorityChip(
          label: 'Medium',
          priority: TaskPriority.medium,
          selected: value == TaskPriority.medium,
          onTap: onChanged == null
              ? null
              : () => onChanged!(TaskPriority.medium),
        ),
        SizedBox(width: 10.w),
        _PriorityChip(
          label: 'Low',
          priority: TaskPriority.low,
          selected: value == TaskPriority.low,
          onTap: onChanged == null ? null : () => onChanged!(TaskPriority.low),
        ),
      ],
    );
  }
}

class _PriorityChip extends StatelessWidget {
  const _PriorityChip({
    required this.label,
    required this.priority,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final TaskPriority priority;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppPalette.priorityColor(priority);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? color : AppColors.blackicons,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            label,
            style: AppTextStyles.boldTitle14.copyWith(
              color: selected
                  ? AppPalette.onPriority(priority)
                  : AppColors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
