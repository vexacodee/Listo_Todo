import 'package:flutter/material.dart';

enum TaskPriority { high, medium, low }

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    required this.priority,
    required this.alert,
    required this.completed,
    required this.accentIndex,
  });

  final String id;
  final String title;
  final String description;
  final DateTime date;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;
  final TaskPriority priority;
  final bool alert;
  final bool completed;
  final int accentIndex;

  TimeOfDay get start => TimeOfDay(hour: startHour, minute: startMinute);

  TimeOfDay get end => TimeOfDay(hour: endHour, minute: endMinute);

  TaskItem copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    int? startHour,
    int? startMinute,
    int? endHour,
    int? endMinute,
    TaskPriority? priority,
    bool? alert,
    bool? completed,
    int? accentIndex,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      startHour: startHour ?? this.startHour,
      startMinute: startMinute ?? this.startMinute,
      endHour: endHour ?? this.endHour,
      endMinute: endMinute ?? this.endMinute,
      priority: priority ?? this.priority,
      alert: alert ?? this.alert,
      completed: completed ?? this.completed,
      accentIndex: accentIndex ?? this.accentIndex,
    );
  }
}
