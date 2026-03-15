import 'package:sawa/features/statuses/data/mapper/status_mapper.dart';
import 'package:sawa/features/statuses/data/obx/status_obx.dart';
import 'package:sawa/features/statuses/data/obx/status_view_obx.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';

import '../../../../core/services/local/objectbox/object_box_service.dart';
import '../../../../core/services/local/objectbox/objectbox.g.dart';

class StatusLocalDataSource {
  StatusLocalDataSource({required this.obx});

  final ObjectBoxService obx;

  Box<StatusObx> get _statusBox => obx.box<StatusObx>();
  Box<StatusViewObx> get _viewBox => obx.box<StatusViewObx>();

  // ── Streams ────────────────────────────────────────────────────────────────

  /// Watches all non-expired statuses EXCLUDING the current user's own.
  /// Own statuses are fetched via [watchMyStatuses] and shown separately
  /// in the "My Status" section — they must not appear in Recent/Viewed.
  Stream<List<UserStatusGroupEntity>> watchStatuses(String currentUserId) {
    final now = DateTime.now().millisecondsSinceEpoch;

    return _statusBox
        .query(
          StatusObx_.expiresAt.greaterThan(now) &
              // Exclude own statuses from the contact feed
              StatusObx_.userId.notEquals(currentUserId),
        )
        .watch(triggerImmediately: true)
        .map((query) {
          final entities = StatusMapper.obxListToEntities(query.find());
          return StatusMapper.groupByUser(entities);
        });
  }

  Stream<List<StatusEntity>> watchMyStatuses(String currentUserId) {
    final now = DateTime.now().millisecondsSinceEpoch;

    return _statusBox
        .query(
          StatusObx_.userId.equals(currentUserId) &
              StatusObx_.expiresAt.greaterThan(now),
        )
        .watch(triggerImmediately: true)
        .map((query) => StatusMapper.obxListToEntities(query.find()));
  }

  // ── Writes ─────────────────────────────────────────────────────────────────

  void saveStatus(StatusEntity entity) {
    obx.runInTransaction(() => _upsertOne(entity));
  }

  void saveStatuses(List<StatusEntity> entities) {
    obx.runInTransaction(() {
      for (final e in entities) {
        _upsertOne(e);
      }
    });
  }

  /// Appends a view record to an existing cached status.
  /// Called after [viewStatus] so the ring indicator updates immediately
  /// without waiting for the next remote sync.
  void markViewed({required String statusId, required String viewerId}) {
    obx.runInTransaction(() {
      final statusRow = _statusBox
          .query(StatusObx_.statusId.equals(statusId))
          .build()
          .findFirst();
      if (statusRow == null) return; // not cached — nothing to update

      // Deduplicate: don't add a duplicate view row
      final alreadyRecorded = _viewBox
          .query(
            StatusViewObx_.statusId.equals(statusId) &
                StatusViewObx_.viewerUserId.equals(viewerId),
          )
          .build()
          .findFirst();
      if (alreadyRecorded != null) return;

      final viewObx = StatusViewObx(
        statusId: statusId,
        viewerUserId: viewerId,
        viewedAt: DateTime.now(),
        // contact_name / profile_image not available locally — left null.
        // The next remote sync will fill them in.
        contactName: null,
        profileImage: null,
      );
      viewObx.status.target = statusRow;
      _viewBox.put(viewObx);
    });
  }

  void _upsertOne(StatusEntity entity) {
    final existing = _statusBox
        .query(StatusObx_.statusId.equals(entity.id))
        .build()
        .findFirst();

    final statusObx = StatusMapper.entityToObx(
      entity,
      existingObxId: existing?.obxId ?? 0,
    );

    _statusBox.put(statusObx);

    for (final view in entity.views) {
      final alreadyStored = _viewBox
          .query(
            StatusViewObx_.statusId.equals(view.statusId) &
                StatusViewObx_.viewerUserId.equals(view.viewerId),
          )
          .build()
          .findFirst();

      if (alreadyStored != null) continue;

      final viewObx = StatusViewObx(
        statusId: view.statusId,
        viewerUserId: view.viewerId,
        viewedAt: view.viewedAt,
        contactName: view.contactName,
        profileImage: view.profileImage,
      );
      viewObx.status.target = statusObx;
      _viewBox.put(viewObx);
    }
  }

  // ── Deletes ────────────────────────────────────────────────────────────────

  void deleteStatus(String statusId) {
    obx.runInTransaction(() {
      final viewIds = _viewBox
          .query(StatusViewObx_.statusId.equals(statusId))
          .build()
          .findIds();
      _viewBox.removeMany(viewIds);

      final statusObxId = _statusBox
          .query(StatusObx_.statusId.equals(statusId))
          .build()
          .findFirst()
          ?.obxId;
      if (statusObxId != null) _statusBox.remove(statusObxId);
    });
  }

  void purgeExpired() {
    obx.runInTransaction(() {
      final now = DateTime.now().millisecondsSinceEpoch;

      final expiredRows = _statusBox
          .query(StatusObx_.expiresAt.lessThan(now))
          .build()
          .find();

      if (expiredRows.isEmpty) return;

      for (final row in expiredRows) {
        final viewIds = _viewBox
            .query(StatusViewObx_.statusId.equals(row.statusId))
            .build()
            .findIds();
        _viewBox.removeMany(viewIds);
      }

      _statusBox.removeMany(expiredRows.map((r) => r.obxId).toList());
    });
  }

  // ── Read ───────────────────────────────────────────────────────────────────

  StatusEntity? getStatus(String statusId) {
    final row = _statusBox
        .query(StatusObx_.statusId.equals(statusId))
        .build()
        .findFirst();
    return row == null ? null : StatusMapper.obxToEntity(row);
  }
}
