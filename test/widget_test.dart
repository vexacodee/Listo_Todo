import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/core/database/app_database.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/models/user_profile.dart';
import 'package:todolist/core/providers/app_scope.dart';
import 'package:todolist/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final scope = await AppScope.load();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(scope.database)],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('first launch welcomes the user and starts empty', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('Your day,\nin order.'), findsOneWidget);
    expect(find.text('Mobile App Research'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Sara');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Sara'), findsWidgets);
    expect(find.text('Your day is clear'), findsOneWidget);
    expect(find.text('Nothing due\ntoday'), findsOneWidget);

    final saved = await AppDatabase.open();
    expect(saved.profile?.name, 'Sara');
    expect(saved.tasks, isEmpty);
  });

  testWidgets('a returning user skips the welcome', (tester) async {
    final database = await AppDatabase.open();
    await database.saveProfile(
      UserProfile(name: 'Sara', createdAt: DateTime(2026, 1, 1)),
    );

    await pumpApp(tester);

    expect(find.text('Your day,\nin order.'), findsNothing);
    expect(find.textContaining('Sara'), findsWidgets);
    expect(find.text('Progress'), findsOneWidget);
  });

  testWidgets('search filters the board and see all opens that list', (
    tester,
  ) async {
    final today = DateTime.now();
    final database = await AppDatabase.open();
    await database.saveProfile(
      UserProfile(name: 'Sara', createdAt: DateTime(2026, 1, 1)),
    );
    await database.insertTask(
      TaskItem(
        id: 'milk',
        title: 'Buy milk',
        description: 'Grocery',
        date: DateTime(today.year, today.month, today.day),
        startHour: 9,
        startMinute: 0,
        endHour: 9,
        endMinute: 30,
        priority: TaskPriority.medium,
        alert: false,
        completed: false,
        accentIndex: 0,
      ),
    );
    await database.insertTask(
      TaskItem(
        id: 'book',
        title: 'Read book',
        description: 'Evening',
        date: DateTime(today.year, today.month, today.day),
        startHour: 20,
        startMinute: 0,
        endHour: 21,
        endMinute: 0,
        priority: TaskPriority.low,
        alert: false,
        completed: false,
        accentIndex: 1,
      ),
    );

    await pumpApp(tester);

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('Read book'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'milk');
    await tester.pumpAndSettle();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('Read book'), findsNothing);
    expect(find.text('Results'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('See All').first);
    await tester.pumpAndSettle();

    expect(find.text('All Tasks'), findsOneWidget);
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('Read book'), findsOneWidget);
  });
}
