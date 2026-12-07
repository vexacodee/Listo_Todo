import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todolist/config/app_palette.dart';
import 'package:todolist/config/style.dart';

class GradientButton extends StatelessWidget {
  const GradientButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: AppPalette.brandGradient,
        ),
        child: Text(label, style: AppTextStyles.boldTitle16),
      ),
    );
  }
}

class DarkButton extends StatelessWidget {
  const DarkButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.blackicons,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Text(label, style: AppTextStyles.boldTitle14),
      ),
    );
  }
}
