import 'package:flutter/material.dart';

import '../../../../../core/services/local/objectbox/object_box_service.dart';
import '../../../../../core/services/local/objectbox/objectbox.g.dart';
import '../../model/user_obx.dart';

class AuthLocalDataSource {
  final ObjectBoxService objectBox;

  AuthLocalDataSource(this.objectBox);

  // Save or update
  void upsertUser(UserObx user) {
    // If the user already exists, update it
    final existing = objectBox.store
        .box<UserObx>()
        .query(UserObx_.serverId.equals(user.serverId))
        .build()
        .findFirst();

    if (existing != null) {
      user.obxId = existing.obxId;
    }

    objectBox.put(user);
  }

  // Save or update all users
  void upsertUsers(List<UserObx> users) {
    for (final u in users) {
      upsertUser(u);
    }
  }

  // Get user by id
  UserObx? getUserById(String serverId) {
    final response = objectBox.store.box<UserObx>();
    return response
        .query(UserObx_.serverId.equals(serverId))
        .build()
        .findFirst();
  }

  // Get user by phone number
  UserObx? getUserByPhoneNumber(String phoneNumber) {
    final response = objectBox.store.box<UserObx>();
    return response
        .query(UserObx_.phoneNumber.equals(phoneNumber))
        .build()
        .findFirst();
  }

  /// Get all users
  List<UserObx> getAllUsers() {
    return objectBox.store.box<UserObx>().getAll();
  }

  // Delete user
  void deleteUser(String serverId) {
    final user = getUserById(serverId);
    if (user != null) {
      objectBox.remove<UserObx>(user.obxId);
    }
  }

  void updateLastSeen(String userId) {
    final box = objectBox.store.box<UserObx>();
    final user = box
        .query(UserObx_.serverId.equals(userId))
        .build()
        .findFirst();

    if (user != null) {
      user.lastSeenAt = DateTime.now().toUtc();
      box.put(user); // This updates the specific obxId
      debugPrint("Local DB Updated: ${user.lastSeenAt}");
    } else {
      debugPrint("Local DB Update Failed: User $userId not found");
    }
  }

  // Delete all users
  void clearAll() {
    objectBox.store.box<UserObx>().removeAll();
  }
}
