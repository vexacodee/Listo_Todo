import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/providers/task_list_provider.dart';
import 'package:todolist/core/utils/task_format.dart';
import 'package:todolist/core/widgets/gradient_button.dart';
import 'package:todolist/core/widgets/week_day_strip.dart';
import 'package:todolist/features/features_task/widgets/alert_switch.dart';
import 'package:todolist/features/features_task/widgets/priority_selector.dart';
import 'package:todolist/features/features_task/widgets/task_top_bar.dart';
import 'package:todolist/features/features_task/widgets/time_box.dart';

class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final task = ref.watch(taskByIdProvider(taskId));

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: task == null
            ? Center(
                child: Text(
                  'Task not found',
                  style: AppTextStyles.largeTitle14,
                ),
              )
            : Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
                child: Column(
                  children: [
                    TaskTopBar(
                      title: task.title,
                      dateLabel: longDate(task.date),
                    ),
                    SizedBox(height: 20.h),
                    Expanded(
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        children: [
                          WeekDayStrip(
                            selected: task.date,
                            onChanged: (day) {
                              ref
                                  .read(taskListProvider.notifier)
                                  .updateTask(task.copyWith(date: day));
                            },
                          ),
                          SizedBox(height: 22.h),
                          Text('Schedule', style: AppTextStyles.boldTitle16),
                          SizedBox(height: 12.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: AppColors.blackicons,
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: AppTextStyles.boldTitle16,
                                ),
                                if (task.description.isNotEmpty) ...[
                                  SizedBox(height: 8.h),
                                  Text(
                                    task.description,
                                    style: AppTextStyles.largeTitle12.copyWith(
                                      color: AppColors.grey,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            children: [
                              Expanded(
                                child: TimeBox(
                                  label: 'Start Time',
                                  time: task.start,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: TimeBox(
                                  label: 'End Time',
                                  time: task.end,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 22.h),
                          Text('Priority', style: AppTextStyles.boldTitle16),
                          SizedBox(height: 12.h),
                          PrioritySelector(
                            value: task.priority,
                            onChanged: null,
                          ),
                          SizedBox(height: 8.h),
                          AlertSwitch(
                            value: task.alert,
                            onChanged: (value) {
                              ref
                                  .read(taskListProvider.notifier)
                                  .updateTask(task.copyWith(alert: value));
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: GradientButton(
                            label: 'Edit Task',
                            onTap: () => context.push('/create?id=${task.id}'),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: DarkButton(
                            label: 'Delete Task',
                            onTap: () {
                              ref
                                  .read(taskListProvider.notifier)
                                  .removeTask(task.id);
                              context.pop();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
