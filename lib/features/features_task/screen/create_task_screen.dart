import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/providers/task_list_provider.dart';
import 'package:todolist/core/utils/task_format.dart';
import 'package:todolist/core/widgets/dark_field.dart';
import 'package:todolist/core/widgets/gradient_button.dart';
import 'package:todolist/core/widgets/week_day_strip.dart';
import 'package:todolist/features/features_task/widgets/alert_switch.dart';
import 'package:todolist/features/features_task/widgets/priority_selector.dart';
import 'package:todolist/features/features_task/widgets/task_top_bar.dart';
import 'package:todolist/features/features_task/widgets/time_box.dart';

class CreateTaskScreen extends ConsumerStatefulWidget {
  const CreateTaskScreen({super.key, this.taskId});

  final String? taskId;

  @override
  ConsumerState<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends ConsumerState<CreateTaskScreen> {
  late final TextEditingController _name;
  late final TextEditingController _description;
  late DateTime _date;
  late TimeOfDay _start;
  late TimeOfDay _end;
  late TaskPriority _priority;
  late bool _alert;
  TaskItem? _existing;

  @override
  void initState() {
    super.initState();
    final id = widget.taskId;
    final existing = id == null ? null : ref.read(taskByIdProvider(id));
    _existing = existing;
    _date = existing == null
        ? dateOnly(DateTime.now())
        : dateOnly(existing.date);
    _start = existing?.start ?? const TimeOfDay(hour: 18, minute: 0);
    _end = existing?.end ?? const TimeOfDay(hour: 21, minute: 0);
    _priority = existing?.priority ?? TaskPriority.medium;
    _alert = existing?.alert ?? true;
    _name = TextEditingController(text: existing?.title ?? '');
    _description = TextEditingController(text: existing?.description ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _start : _end,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              surface: AppColors.blackicons,
              onSurface: AppColors.white,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        _start = picked;
      } else {
        _end = picked;
      }
    });
  }

  void _save() {
    final title = _name.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.blackicons,
          content: Text(
            'Please enter a task name',
            style: AppTextStyles.largeTitle14,
          ),
        ),
      );
      return;
    }

    final existing = _existing;
    final task = TaskItem(
      id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: _description.text.trim(),
      date: dateOnly(_date),
      startHour: _start.hour,
      startMinute: _start.minute,
      endHour: _end.hour,
      endMinute: _end.minute,
      priority: _priority,
      alert: _alert,
      completed: existing?.completed ?? false,
      accentIndex: existing?.accentIndex ?? title.hashCode.abs() % 3,
    );
    final notifier = ref.read(taskListProvider.notifier);
    if (existing == null) {
      notifier.addTask(task);
    } else {
      notifier.updateTask(task);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final editing = _existing != null;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
          child: Column(
            children: [
              TaskTopBar(
                title: editing ? 'Edit task' : 'Create new task',
                dateLabel: weekRangeLabel(_date),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    WeekDayStrip(
                      selected: _date,
                      onChanged: (day) => setState(() => _date = day),
                    ),
                    SizedBox(height: 22.h),
                    Text('Schedule', style: AppTextStyles.boldTitle16),
                    SizedBox(height: 12.h),
                    DarkField(controller: _name, hint: 'Name'),
                    SizedBox(height: 12.h),
                    DarkField(
                      controller: _description,
                      hint: 'Description',
                      maxLines: 4,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: TimeBox(
                            label: 'Start Time',
                            time: _start,
                            onTap: () => _pickTime(isStart: true),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TimeBox(
                            label: 'End Time',
                            time: _end,
                            onTap: () => _pickTime(isStart: false),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 22.h),
                    Text('Priority', style: AppTextStyles.boldTitle16),
                    SizedBox(height: 12.h),
                    PrioritySelector(
                      value: _priority,
                      onChanged: (priority) =>
                          setState(() => _priority = priority),
                    ),
                    SizedBox(height: 8.h),
                    AlertSwitch(
                      value: _alert,
                      onChanged: (value) => setState(() => _alert = value),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              GradientButton(
                label: editing ? 'Save Task' : 'Create Task',
                onTap: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
