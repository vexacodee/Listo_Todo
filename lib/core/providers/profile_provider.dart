import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todolist/core/models/user_profile.dart';
import 'package:todolist/core/providers/app_scope.dart';

final profileProvider = NotifierProvider<ProfileNotifier, UserProfile?>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<UserProfile?> {
  @override
  UserProfile? build() => ref.read(databaseProvider).profile;

  Future<void> saveName(String rawName) async {
    final name = rawName.trim();
    if (name.isEmpty) return;
    final profile = UserProfile(
      name: name,
      createdAt: state?.createdAt ?? DateTime.now(),
    );
    await ref.read(databaseProvider).saveProfile(profile);
    state = profile;
  }
}
