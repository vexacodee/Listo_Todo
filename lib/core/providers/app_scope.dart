import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todolist/core/database/app_database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  throw StateError('Database has not been opened');
});

class AppScope {
  const AppScope(this.database);

  final AppDatabase database;

  static Future<AppScope> load() async {
    return AppScope(await AppDatabase.open());
  }
}
