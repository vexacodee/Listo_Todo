import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/config/style.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/providers/profile_provider.dart';
import 'package:todolist/core/providers/task_list_provider.dart';
import 'package:todolist/core/utils/task_format.dart';
import 'package:todolist/core/utils/task_scope.dart';
import 'package:todolist/features/features_home/widgets/empty_board.dart';
import 'package:todolist/features/features_home/widgets/home_header.dart';
import 'package:todolist/features/features_home/widgets/progress_card.dart';
import 'package:todolist/features/features_home/widgets/section_header.dart';
import 'package:todolist/features/features_home/widgets/task_search_field.dart';
import 'package:todolist/features/features_home/widgets/task_tile.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<TaskItem> _sorted(Iterable<TaskItem> tasks) {
    final items = tasks.toList()..sort(compareTasks);
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(profileProvider)?.name ?? '';
    final today = dateOnly(DateTime.now());
    final tasks = ref.watch(taskListProvider);
    final searching = _query.trim().isNotEmpty;
    final results = _sorted(
      tasks.where((task) => taskMatchesQuery(task, _query)),
    );
    final todayTasks = tasksInScope(tasks, TaskScope.today);
    final tomorrowTasks = tasksInScope(tasks, TaskScope.tomorrow);
    final earlierTasks = tasksInScope(tasks, TaskScope.earlier);
    final upcomingTasks = tasksInScope(tasks, TaskScope.upcoming);
    final allToday = tasks.where((task) => isSameDay(task.date, today));
    final completed = allToday.where((task) => task.completed).length;
    final remaining = allToday.where((task) => !task.completed).length;
    final nothingToShow = searching
        ? results.isEmpty
        : todayTasks.isEmpty &&
              tomorrowTasks.isEmpty &&
              earlierTasks.isEmpty &&
              upcomingTasks.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.black,
      floatingActionButton: GestureDetector(
        onTap: () => context.push('/create'),
        child: Container(
          width: 54.w,
          height: 54.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Icon(Icons.add, color: AppColors.white, size: 28.sp),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
          child: Column(
            children: [
              HomeHeader(name: name, remaining: remaining),
              SizedBox(height: 20.h),
              TaskSearchField(
                controller: _search,
                onChanged: (value) => setState(() => _query = value),
              ),
              SizedBox(height: 22.h),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: 88.h),
                  children: [
                    SectionHeader(
                      title: 'Progress',
                      onSeeAll: () => context.push('/tasks/all'),
                    ),
                    SizedBox(height: 12.h),
                    ProgressCard(completed: completed, total: allToday.length),
                    SizedBox(height: 22.h),
                    if (tasks.isEmpty)
                      const EmptyBoard()
                    else if (nothingToShow)
                      Padding(
                        padding: EdgeInsets.only(top: 24.h),
                        child: Text(
                          'No tasks found',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.largeTitle14.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      )
                    else if (searching)
                      _TaskSection(title: 'Results', tasks: results)
                    else ...[
                      _TaskSection(
                        title: 'Earlier',
                        tasks: earlierTasks,
                        onSeeAll: () => context.push('/tasks/earlier'),
                      ),
                      _TaskSection(
                        title: "Today's Task",
                        tasks: todayTasks,
                        onSeeAll: () => context.push('/tasks/today'),
                      ),
                      _TaskSection(
                        title: 'Tomorrow Task',
                        tasks: tomorrowTasks,
                        onSeeAll: () => context.push('/tasks/tomorrow'),
                      ),
                      _TaskSection(
                        title: 'Upcoming',
                        tasks: upcomingTasks,
                        onSeeAll: () => context.push('/tasks/upcoming'),
                      ),
                    ],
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

class _TaskSection extends ConsumerWidget {
  const _TaskSection({
    required this.title,
    required this.tasks,
    this.onSeeAll,
  });

  final String title;
  final List<TaskItem> tasks;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tasks.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SectionHeader(title: title, onSeeAll: onSeeAll),
        SizedBox(height: 12.h),
        for (final task in tasks)
          TaskTile(
            task: task,
            onTap: () => context.push('/task/${task.id}'),
            onToggle: () =>
                ref.read(taskListProvider.notifier).toggleCompleted(task.id),
          ),
        SizedBox(height: 10.h),
      ],
    );
  }
}
