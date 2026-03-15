import 'dart:convert';

import 'package:sawa/features/statuses/data/models/status_model/status_model.dart';
import 'package:sawa/features/statuses/data/models/status_view_model.dart/status_view_model.dart';
import 'package:sawa/features/statuses/data/obx/status_obx.dart';
import 'package:sawa/features/statuses/data/obx/status_view_obx.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/status_view_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';

import '../../../../core/utils/enums/status_media_type.dart';

// ─────────────────────────────────────────────────────────────────────────────
// StatusMapper
//
// All fields are flat — contact_name and profile_image come directly from
// the Supabase views. No nested objects, no contactNames map.
// ─────────────────────────────────────────────────────────────────────────────

abstract final class StatusMapper {
  StatusMapper._();

  // ── Model → Entity ──────────────────────────────────────────────────────

  static StatusEntity modelToEntity(StatusModel model) {
    return StatusEntity(
      id: model.id,
      userId: model.userId,
      mediaUrl: model.mediaUrl,
      mediaType: model.mediaType,
      textContent: model.textContent,
      backgroundColor: model.backgroundColor,
      createdAt: model.createdAt,
      expiresAt: model.expiresAt,
      metadata: model.metadata,
      contactName: model.contactName,
      profileImage: model.profileImage,
    );
  }

  static StatusViewEntity viewModelToEntity(StatusViewModel vm) {
    return StatusViewEntity(
      statusId: vm.statusId,
      viewerId: vm.viewerId,
      viewedAt: vm.viewedAt,
      contactName: vm.contactName,
      profileImage: vm.profileImage,
    );
  }

  // ── Entity → Model ──────────────────────────────────────────────────────
  // Used when sending a create request to the remote DS.
  // contact_name and profile_image are omitted — they are resolved
  // server-side by status_feed_view and returned in the response.

  static StatusModel entityToModel(StatusEntity entity) {
    return StatusModel(
      id: entity.id,
      userId: entity.userId,
      mediaUrl: entity.mediaUrl,
      mediaType: entity.mediaType,
      textContent: entity.textContent,
      backgroundColor: entity.backgroundColor,
      createdAt: entity.createdAt,
      expiresAt: entity.expiresAt,
      metadata: entity.metadata,
    );
  }

  // ── Obx → Entity ────────────────────────────────────────────────────────

  static StatusEntity obxToEntity(StatusObx obx) {
    return StatusEntity(
      id: obx.statusId,
      userId: obx.userId,
      mediaUrl: obx.mediaUrl,
      mediaType: StatusMediaType.fromString(obx.mediaType),
      textContent: obx.textContent,
      backgroundColor: obx.backgroundColor,
      createdAt: obx.createdAt,
      expiresAt: obx.expiresAt,
      metadata: obx.metadataJson.isEmpty
          ? {}
          : Map<String, dynamic>.from(jsonDecode(obx.metadataJson) as Map),
      contactName: obx.contactName,
      profileImage: obx.profileImage,
      views: obx.views.map(_viewObxToEntity).toList(),
    );
  }

  static StatusViewEntity _viewObxToEntity(StatusViewObx obx) {
    return StatusViewEntity(
      statusId: obx.statusId,
      viewerId: obx.viewerUserId,
      viewedAt: obx.viewedAt,
      contactName: obx.contactName,
      profileImage: obx.profileImage,
    );
  }

  // ── Entity → Obx ────────────────────────────────────────────────────────

  static StatusObx entityToObx(StatusEntity entity, {int existingObxId = 0}) {
    return StatusObx(
      obxId: existingObxId,
      statusId: entity.id,
      userId: entity.userId,
      mediaUrl: entity.mediaUrl,
      mediaType: entity.mediaType.value,
      textContent: entity.textContent,
      backgroundColor: entity.backgroundColor,
      createdAt: entity.createdAt,
      expiresAt: entity.expiresAt,
      metadataJson: entity.metadata.isEmpty ? '' : jsonEncode(entity.metadata),
      contactName: entity.contactName,
      profileImage: entity.profileImage,
    );
  }

  static List<StatusViewObx> entityViewsToObx(
    StatusEntity entity,
    StatusObx parentObx,
  ) {
    return entity.views.map((view) {
      final viewObx = StatusViewObx(
        statusId: view.statusId,
        viewerUserId: view.viewerId,
        viewedAt: view.viewedAt,
        contactName: view.contactName,
        profileImage: view.profileImage,
      );
      viewObx.status.target = parentObx;
      return viewObx;
    }).toList();
  }

  // ── List helpers ─────────────────────────────────────────────────────────

  static List<StatusEntity> modelsToEntities(List<StatusModel> models) =>
      models.map(modelToEntity).toList();

  static List<StatusEntity> obxListToEntities(List<StatusObx> obxList) =>
      obxList.map(obxToEntity).toList();

  static List<StatusViewEntity> viewModelsToEntities(
    List<StatusViewModel> models,
  ) => models.map(viewModelToEntity).toList();

  // ── Group helper ─────────────────────────────────────────────────────────

  static List<UserStatusGroupEntity> groupByUser(List<StatusEntity> statuses) {
    final grouped = <String, List<StatusEntity>>{};
    for (final s in statuses) {
      grouped.putIfAbsent(s.userId, () => []).add(s);
    }
    return grouped.entries.map((e) {
        final first = e.value.first;
        return UserStatusGroupEntity(
          userId: e.key,
          contactName: first.contactName,
          profileImage: first.profileImage,
          statuses: e.value,
        );
      }).toList()
      ..sort((a, b) => b.latest.createdAt.compareTo(a.latest.createdAt));
  }
}
