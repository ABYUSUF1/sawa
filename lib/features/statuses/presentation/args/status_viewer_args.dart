import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';

/// Unified entry point for the status viewer.
/// Pass as GoRouter `extra`.
///
/// From My Status tile:
///   StatusViewerArgs.own(statuses: myStatuses)
///
/// From a contact tile:
///   StatusViewerArgs.contact(group: group, currentUserId: uid, startIndex: i)
sealed class StatusViewerArgs {
  const StatusViewerArgs();

  const factory StatusViewerArgs.own({required List<StatusEntity> statuses}) =
      StatusViewerArgsOwn;

  const factory StatusViewerArgs.contact({
    required UserStatusGroupEntity group,
    required String currentUserId,
    int startIndex,
  }) = StatusViewerArgsContact;
}

final class StatusViewerArgsOwn extends StatusViewerArgs {
  final List<StatusEntity> statuses;
  const StatusViewerArgsOwn({required this.statuses});
}

final class StatusViewerArgsContact extends StatusViewerArgs {
  final UserStatusGroupEntity group;
  final String currentUserId;
  final int startIndex;
  const StatusViewerArgsContact({
    required this.group,
    required this.currentUserId,
    this.startIndex = 0,
  });
}
