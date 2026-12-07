import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/app_palette.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/providers/profile_provider.dart';
import 'package:todolist/core/widgets/dark_field.dart';
import 'package:todolist/core/widgets/gradient_button.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final TextEditingController _name = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_saving) return;
    final name = _name.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.blackicons,
          content: Text(
            'Please enter your name',
            style: AppTextStyles.largeTitle14,
          ),
        ),
      );
      return;
    }

    setState(() => _saving = true);
    await ref.read(profileProvider.notifier).saveName(name);
    if (!mounted) return;
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    const _WelcomeMark(),
                    Text(
                      'WELCOME',
                      style: AppTextStyles.boldTitle12.copyWith(
                        color: AppColors.primary,
                        letterSpacing: 1.8,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Your day,\nin order.',
                      style: AppTextStyles.boldTitle24.copyWith(
                        fontSize: 32.sp,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'A private list that stays on this device. No account, and no internet.',
                      style: AppTextStyles.largeTitle14.copyWith(
                        color: AppColors.grey,
                        height: 1.45,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 22.h),
                    const Row(
                      children: [
                        Expanded(
                          child: _Point(
                            icon: Icons.wifi_off_rounded,
                            label: 'Offline',
                          ),
                        ),
                        Expanded(
                          child: _Point(
                            icon: Icons.lock_outline_rounded,
                            label: 'Private',
                          ),
                        ),
                        Expanded(
                          child: _Point(
                            icon: Icons.phone_iphone_rounded,
                            label: 'On device',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'What should we call you?',
                style: AppTextStyles.boldTitle14,
              ),
              SizedBox(height: 10.h),
              DarkField(
                controller: _name,
                hint: 'Your name',
                autofocus: true,
                maxLength: 32,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _continue(),
              ),
              SizedBox(height: 10.h),
              Text(
                'Stored on this device only',
                style: AppTextStyles.largeTitle10.copyWith(
                  color: AppColors.grey,
                ),
              ),
              SizedBox(height: 10.h),
              GradientButton(
                label: _saving ? 'Saving...' : 'Continue',
                onTap: _continue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeMark extends StatelessWidget {
  const _WelcomeMark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 136.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.42),
                  AppColors.primary.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          Container(
            width: 76.w,
            height: 76.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppPalette.brandGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.38),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              Icons.checklist_rounded,
              color: AppColors.white,
              size: 34.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class _Point extends StatelessWidget {
  const _Point({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 6.w),
      decoration: BoxDecoration(
        color: AppColors.blackicons,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 18.sp),
          SizedBox(height: 6.h),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.largeTitle10.copyWith(color: AppColors.grey),
          ),
        ],
      ),
    );
  }
}
