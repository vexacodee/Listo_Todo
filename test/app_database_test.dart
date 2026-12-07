import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/core/database/app_database.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/models/user_profile.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('a new database has no profile and no sample tasks', () async {
    final database = await AppDatabase.open();

    expect(database.profile, isNull);
    expect(database.tasks, isEmpty);
  });

  test('profile and tasks survive a fresh open', () async {
    final first = await AppDatabase.open();
    await first.saveProfile(
      UserProfile(name: 'Sara', createdAt: DateTime.utc(2026, 5, 1)),
    );
    await first.insertTask(
      TaskItem(
        id: 'write-notes',
        title: 'Write notes',
        description: 'Offline only',
        date: DateTime(2026, 5, 2),
        startHour: 9,
        startMinute: 15,
        endHour: 10,
        endMinute: 0,
        priority: TaskPriority.high,
        alert: true,
        completed: false,
        accentIndex: 1,
      ),
    );

    final second = await AppDatabase.open();
    expect(second.profile?.name, 'Sara');
    expect(second.tasks, hasLength(1));
    expect(second.tasks.single.title, 'Write notes');
    expect(second.tasks.single.alert, isTrue);
    expect(second.tasks.single.priority, TaskPriority.high);

    await second.updateTask(second.tasks.single.copyWith(completed: true));
    await second.deleteTask('missing');

    final third = await AppDatabase.open();
    expect(third.tasks.single.completed, isTrue);

    await third.deleteTask('write-notes');
    final fourth = await AppDatabase.open();
    expect(fourth.tasks, isEmpty);
    expect(fourth.profile?.name, 'Sara');
  });
}
