import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todolist/core/providers/profile_provider.dart';
import 'package:todolist/core/utils/task_scope.dart';
import 'package:todolist/features/features_home/screen/all_tasks_screen.dart';
import 'package:todolist/features/features_home/screen/home_screen.dart';
import 'package:todolist/features/features_task/screen/create_task_screen.dart';
import 'package:todolist/features/features_task/screen/task_detail_screen.dart';
import 'package:todolist/features/features_welcome/screen/welcome_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.onDispose(refresh.dispose);
  ref.listen(profileProvider, (previous, next) {
    refresh.value++;
  });

  final router = GoRouter(
    initialLocation: ref.read(profileProvider) == null ? '/welcome' : '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final hasProfile = ref.read(profileProvider) != null;
      final onWelcome = state.matchedLocation == '/welcome';
      if (!hasProfile && !onWelcome) return '/welcome';
      if (hasProfile && onWelcome) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/tasks/:scope',
        builder: (context, state) {
          return AllTasksScreen(
            scope: parseTaskScope(state.pathParameters['scope'] ?? 'all'),
          );
        },
      ),
      GoRoute(
        path: '/create',
        builder: (context, state) {
          return CreateTaskScreen(taskId: state.uri.queryParameters['id']);
        },
      ),
      GoRoute(
        path: '/task/:id',
        builder: (context, state) {
          return TaskDetailScreen(taskId: state.pathParameters['id']!);
        },
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
