import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/providers/task_list_provider.dart';
import 'package:todolist/core/utils/task_scope.dart';
import 'package:todolist/features/features_home/widgets/task_search_field.dart';
import 'package:todolist/features/features_home/widgets/task_tile.dart';
import 'package:todolist/features/features_task/widgets/task_top_bar.dart';

class AllTasksScreen extends ConsumerStatefulWidget {
  const AllTasksScreen({super.key, required this.scope});

  final TaskScope scope;

  @override
  ConsumerState<AllTasksScreen> createState() => _AllTasksScreenState();
}

class _AllTasksScreenState extends ConsumerState<AllTasksScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scoped = tasksInScope(ref.watch(taskListProvider), widget.scope);
    final tasks = scoped.where((task) => taskMatchesQuery(task, _query)).toList();
    final countLabel = tasks.length == 1 ? '1 task' : '${tasks.length} tasks';

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
          child: Column(
            children: [
              TaskTopBar(
                title: taskScopeTitle(widget.scope),
                dateLabel: countLabel,
              ),
              SizedBox(height: 20.h),
              TaskSearchField(
                controller: _search,
                onChanged: (value) => setState(() => _query = value),
              ),
              SizedBox(height: 18.h),
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Text(
                          _query.trim().isEmpty
                              ? 'No tasks yet'
                              : 'No tasks found',
                          style: AppTextStyles.largeTitle14.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      )
                    : ListView(
                        physics: const BouncingScrollPhysics(),
                        children: [
                          for (final task in tasks)
                            TaskTile(
                              task: task,
                              onTap: () => context.push('/task/${task.id}'),
                              onToggle: () => ref
                                  .read(taskListProvider.notifier)
                                  .toggleCompleted(task.id),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
