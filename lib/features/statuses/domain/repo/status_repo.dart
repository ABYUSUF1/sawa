import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/status_view_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';

abstract class StatusRepo {
  /// Live stream of all non-expired statuses from contacts + own,
  /// grouped by user for the status list screen.
  Stream<List<UserStatusGroupEntity>> watchStatuses();

  /// Live stream of the current user's own statuses.
  Stream<List<StatusEntity>> watchMyStatuses();

  /// Live stream of viewers for the current user's own statuses.
  Stream<List<StatusViewEntity>> watchMyStatusViews();

  /// Post a new status.
  Future<void> createStatus(StatusEntity status);

  /// Mark a status as viewed by the current user.
  Future<void> viewStatus(String statusId);

  /// Delete one of the current user's own statuses.
  Future<void> deleteStatus(String statusId);

  /// Remove all expired statuses from the local cache.
  void purgeExpired();
}
