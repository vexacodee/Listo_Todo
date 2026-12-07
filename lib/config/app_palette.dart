import 'package:flutter/material.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/models/task_item.dart';

abstract class AppPalette {
  static const List<Color> taskAccents = [
    AppColors.primary,
    AppColors.pastellavenderpink,
    AppColors.babyblue,
  ];

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.primary, Color(0xffF3B6E8)],
  );

  static Color accent(int index) => taskAccents[index % taskAccents.length];

  static Color priorityColor(TaskPriority priority) {
    return switch (priority) {
      TaskPriority.high => AppColors.pastellavenderpink,
      TaskPriority.medium => AppColors.primary,
      TaskPriority.low => AppColors.babyblue,
    };
  }

  static Color onPriority(TaskPriority priority) {
    return priority == TaskPriority.low ? AppColors.black : AppColors.white;
  }
}
