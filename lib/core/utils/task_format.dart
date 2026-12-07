import 'package:flutter/material.dart';

const _shortMonths = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const _longMonths = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const weekDayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

DateTime startOfWeek(DateTime date) {
  final day = dateOnly(date);
  return day.subtract(Duration(days: day.weekday - DateTime.monday));
}

String longDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  return '$day ${_longMonths[date.month - 1]}';
}

String shortDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  return '$day ${_shortMonths[date.month - 1]}';
}

String weekRangeLabel(DateTime date) {
  final start = startOfWeek(date);
  final end = start.add(const Duration(days: 6));
  return '${shortDate(start)}-${shortDate(end)}';
}

String formatClock(TimeOfDay time) {
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';
  final hourText = hour.toString().padLeft(2, '0');
  return '$hourText : $minute $period';
}
