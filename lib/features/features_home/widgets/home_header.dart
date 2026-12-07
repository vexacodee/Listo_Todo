import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/style.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.name, required this.remaining});

  final String name;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greeting(name),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.largeTitle12.copyWith(
                  color: AppColors.primary,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 6.h),
              _headline(),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Container(
          width: 44.w,
          height: 44.w,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.pastellavenderpink],
            ),
          ),
          child: Text(
            _initial(name),
            style: AppTextStyles.boldTitle16.copyWith(color: AppColors.white),
          ),
        ),
      ],
    );
  }

  Widget _headline() {
    final style = AppTextStyles.boldTitle20.copyWith(height: 1.35);
    if (remaining == 0) {
      return Text('Nothing due\ntoday', style: style);
    }

    final countLabel = remaining == 1 ? '1 task' : '$remaining tasks';
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          const TextSpan(text: 'You have got '),
          TextSpan(text: countLabel),
          const TextSpan(text: '\ntoday to complete'),
        ],
      ),
    );
  }
}

String _greeting(String name) {
  final hour = DateTime.now().hour;
  final hello = hour < 12
      ? 'Good morning'
      : hour < 17
      ? 'Good afternoon'
      : 'Good evening';
  final who = name.trim().isEmpty ? 'there' : name.trim();
  return '$hello, $who';
}

String _initial(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '?';
  return String.fromCharCode(trimmed.runes.first).toUpperCase();
}
