import 'package:flutter/material.dart';
import 'package:todolist/config/style.dart';

class AlertSwitch extends StatelessWidget {
  const AlertSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Get alert for this task',
            style: AppTextStyles.largeTitle14,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) return AppColors.white;
            return AppColors.grey;
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) return AppColors.primary;
            return const Color(0xff2E2E2E);
          }),
        ),
      ],
    );
  }
}
