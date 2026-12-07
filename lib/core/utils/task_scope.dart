import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/utils/task_format.dart';

enum TaskScope { all, today, tomorrow, earlier, upcoming }

TaskScope parseTaskScope(String raw) {
  return switch (raw) {
    'today' => TaskScope.today,
    'tomorrow' => TaskScope.tomorrow,
    'earlier' => TaskScope.earlier,
    'upcoming' => TaskScope.upcoming,
    _ => TaskScope.all,
  };
}

String taskScopeTitle(TaskScope scope) {
  return switch (scope) {
    TaskScope.all => 'All Tasks',
    TaskScope.today => "Today's Task",
    TaskScope.tomorrow => 'Tomorrow Task',
    TaskScope.earlier => 'Earlier',
    TaskScope.upcoming => 'Upcoming',
  };
}

bool taskMatchesQuery(TaskItem task, String query) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return true;
  return task.title.toLowerCase().contains(needle) ||
      task.description.toLowerCase().contains(needle);
}

List<TaskItem> tasksInScope(Iterable<TaskItem> tasks, TaskScope scope) {
  final today = dateOnly(DateTime.now());
  final tomorrow = today.add(const Duration(days: 1));
  final matched = tasks.where((task) {
    final day = dateOnly(task.date);
    return switch (scope) {
      TaskScope.all => true,
      TaskScope.today => isSameDay(day, today),
      TaskScope.tomorrow => isSameDay(day, tomorrow),
      TaskScope.earlier => day.isBefore(today),
      TaskScope.upcoming => day.isAfter(tomorrow),
    };
  });
  final items = matched.toList()..sort(compareTasks);
  return items;
}

int compareTasks(TaskItem a, TaskItem b) {
  final byDate = dateOnly(a.date).compareTo(dateOnly(b.date));
  if (byDate != 0) return byDate;
  final aStart = a.startHour * 60 + a.startMinute;
  final bStart = b.startHour * 60 + b.startMinute;
  return aStart.compareTo(bStart);
}
