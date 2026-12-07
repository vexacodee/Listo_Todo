import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/core/models/task_item.dart';
import 'package:todolist/core/models/user_profile.dart';
import 'package:todolist/core/utils/task_format.dart';

class AppDatabase {
  AppDatabase._(this._prefs, this._document);

  static const schemaVersion = 1;
  static const _storageKey = 'todolist.database';

  final SharedPreferences _prefs;
  final Map<String, dynamic> _document;
  Future<void> _writes = Future<void>.value();

  static Future<AppDatabase> open() async {
    final prefs = await SharedPreferences.getInstance();
    return AppDatabase._(prefs, _decode(prefs.getString(_storageKey)));
  }

  UserProfile? get profile {
    final row = _document['profile'];
    if (row is! Map) return null;
    final name = row['name'];
    final createdAt = row['created_at'];
    if (name is! String || name.trim().isEmpty || createdAt is! int) {
      return null;
    }
    return UserProfile(
      name: name.trim(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
    );
  }

  List<TaskItem> get tasks {
    final items = <TaskItem>[];
    for (final row in _taskRows) {
      final task = _taskFromRow(row);
      if (task != null) items.add(task);
    }
    items.sort((a, b) {
      final byDate = a.date.compareTo(b.date);
      if (byDate != 0) return byDate;
      final aStart = a.startHour * 60 + a.startMinute;
      final bStart = b.startHour * 60 + b.startMinute;
      return aStart.compareTo(bStart);
    });
    return items;
  }

  Future<void> saveProfile(UserProfile profile) {
    final name = profile.name.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(profile.name, 'name', 'Name cannot be empty');
    }
    _document['profile'] = {
      'id': 1,
      'name': name,
      'created_at': profile.createdAt.millisecondsSinceEpoch,
    };
    return _scheduleWrite();
  }

  Future<void> insertTask(TaskItem task) {
    _taskRows.add(
      _taskToRow(task, createdAt: DateTime.now().millisecondsSinceEpoch),
    );
    return _scheduleWrite();
  }

  Future<void> updateTask(TaskItem task) {
    final rows = _taskRows;
    final index = rows.indexWhere((row) => row['id'] == task.id);
    if (index < 0) return Future<void>.value();
    final createdAt = rows[index]['created_at'];
    rows[index] = _taskToRow(
      task,
      createdAt: createdAt is int
          ? createdAt
          : DateTime.now().millisecondsSinceEpoch,
    );
    return _scheduleWrite();
  }

  Future<void> deleteTask(String id) {
    _taskRows.removeWhere((row) => row['id'] == id);
    return _scheduleWrite();
  }

  List<Map<String, dynamic>> get _taskRows {
    final rows = _document['tasks'];
    if (rows is List<Map<String, dynamic>>) return rows;
    final typed = <Map<String, dynamic>>[];
    if (rows is List) {
      for (final row in rows) {
        if (row is Map) typed.add(Map<String, dynamic>.from(row));
      }
    }
    _document['tasks'] = typed;
    return typed;
  }

  Future<void> _scheduleWrite() {
    final encoded = jsonEncode(_document);
    _writes = _writes.then((_) async {
      await _prefs.setString(_storageKey, encoded);
    });
    return _writes;
  }

  static Map<String, dynamic> _decode(String? raw) {
    if (raw == null || raw.isEmpty) return _empty();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return _empty();
      final version = decoded['schema_version'];
      if (version is! int || version < 1) return _empty();

      final tasks = <Map<String, dynamic>>[];
      final rawTasks = decoded['tasks'];
      if (rawTasks is List) {
        for (final row in rawTasks) {
          if (row is Map) tasks.add(Map<String, dynamic>.from(row));
        }
      }

      Map<String, dynamic>? profile;
      final rawProfile = decoded['profile'];
      if (rawProfile is Map) {
        profile = Map<String, dynamic>.from(rawProfile);
      }

      return {
        'schema_version': schemaVersion,
        'profile': profile,
        'tasks': tasks,
      };
    } catch (_) {
      return _empty();
    }
  }

  static Map<String, dynamic> _empty() {
    return {
      'schema_version': schemaVersion,
      'profile': null,
      'tasks': <Map<String, dynamic>>[],
    };
  }
}

Map<String, dynamic> _taskToRow(TaskItem task, {required int createdAt}) {
  return {
    'id': task.id,
    'title': task.title,
    'description': task.description,
    'task_date': dateOnly(task.date).millisecondsSinceEpoch,
    'start_hour': task.startHour,
    'start_minute': task.startMinute,
    'end_hour': task.endHour,
    'end_minute': task.endMinute,
    'priority': task.priority.index,
    'alert': task.alert,
    'completed': task.completed,
    'accent_index': task.accentIndex,
    'created_at': createdAt,
  };
}

TaskItem? _taskFromRow(Map<String, dynamic> row) {
  final id = row['id'];
  final title = row['title'];
  final date = row['task_date'];
  final startHour = row['start_hour'];
  final startMinute = row['start_minute'];
  final endHour = row['end_hour'];
  final endMinute = row['end_minute'];
  final priority = row['priority'];
  final accent = row['accent_index'];
  if (id is! String ||
      title is! String ||
      title.trim().isEmpty ||
      date is! int ||
      startHour is! int ||
      startMinute is! int ||
      endHour is! int ||
      endMinute is! int ||
      priority is! int ||
      priority < 0 ||
      priority >= TaskPriority.values.length ||
      accent is! int) {
    return null;
  }

  return TaskItem(
    id: id,
    title: title,
    description: row['description'] is String
        ? row['description'] as String
        : '',
    date: DateTime.fromMillisecondsSinceEpoch(date),
    startHour: startHour,
    startMinute: startMinute,
    endHour: endHour,
    endMinute: endMinute,
    priority: TaskPriority.values[priority],
    alert: row['alert'] == true,
    completed: row['completed'] == true,
    accentIndex: accent,
  );
}
