import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/providers/app_scope.dart';

final taskListProvider = NotifierProvider<TaskListNotifier, List<TaskItem>>(
  TaskListNotifier.new,
);

final taskByIdProvider = Provider.family<TaskItem?, String>((ref, id) {
  for (final task in ref.watch(taskListProvider)) {
    if (task.id == id) return task;
  }
  return null;
});

class TaskListNotifier extends Notifier<List<TaskItem>> {
  @override
  List<TaskItem> build() => ref.read(databaseProvider).tasks;

  void addTask(TaskItem task) {
    ref.read(databaseProvider).insertTask(task);
    state = ref.read(databaseProvider).tasks;
  }

  void updateTask(TaskItem task) {
    ref.read(databaseProvider).updateTask(task);
    state = ref.read(databaseProvider).tasks;
  }

  void removeTask(String id) {
    ref.read(databaseProvider).deleteTask(id);
    state = ref.read(databaseProvider).tasks;
  }

  void toggleCompleted(String id) {
    for (final task in state) {
      if (task.id == id) {
        updateTask(task.copyWith(completed: !task.completed));
        return;
      }
    }
  }
}
