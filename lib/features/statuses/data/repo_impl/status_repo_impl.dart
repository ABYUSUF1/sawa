import 'package:sawa/core/services/storage/storage_service.dart';
import 'package:sawa/features/statuses/data/mapper/status_mapper.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/status_view_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';
import 'package:sawa/features/statuses/domain/repo/status_repo.dart';
import 'package:sawa/core/utils/enums/status_media_type.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data_source/status_local_data_source.dart';
import '../data_source/status_remote_data_source.dart';

class StatusRepoImpl implements StatusRepo {
  StatusRepoImpl({
    required this.remote,
    required this.local,
    required this.storage,
    required this.supabase,
  });

  final StatusRemoteDataSource remote;
  final StatusLocalDataSource local;
  final StorageService storage;
  final SupabaseClient supabase;

  String get _currentUserId => supabase.auth.currentUser!.id;

  // ── Streams ────────────────────────────────────────────────────────────────

  @override
  Stream<List<UserStatusGroupEntity>> watchStatuses() {
    // Pass currentUserId so the local DS excludes own statuses from the feed
    return local.watchStatuses(_currentUserId).asyncMap((cached) async {
      _syncStatuses(); // background sync — does not block the stream
      return cached;
    });
  }

  @override
  Stream<List<StatusEntity>> watchMyStatuses() {
    return local.watchMyStatuses(_currentUserId).asyncMap((cached) async {
      _syncStatuses();
      return cached;
    });
  }

  @override
  Stream<List<StatusViewEntity>> watchMyStatusViews() {
    return remote.watchMyStatusViews().map(
      (models) => StatusMapper.viewModelsToEntities(models),
    );
  }

  // ── Mutations ──────────────────────────────────────────────────────────────

  @override
  Future<void> createStatus(StatusEntity status) async {
    // ── Step 1: upload media file to storage (image & video only) ──────────
    String? remoteMediaUrl = status.mediaUrl;

    final needsUpload =
        status.mediaType != StatusMediaType.text &&
        status.mediaUrl != null &&
        !status.mediaUrl!.startsWith('http');

    if (needsUpload) {
      remoteMediaUrl = await storage.uploadStatusMedia(
        userId: _currentUserId,
        localPath: status.mediaUrl!,
      );

      if (remoteMediaUrl == null) {
        throw Exception('Failed to upload status media to storage.');
      }
    }

    // ── Step 2: insert DB row with the remote URL ───────────────────────────
    final statusWithUrl = status.copyWith(mediaUrl: remoteMediaUrl);

    final created = await remote.createStatus(
      StatusMapper.entityToModel(statusWithUrl),
    );

    // ── Step 3: cache the created status locally ────────────────────────────
    local.saveStatus(StatusMapper.modelToEntity(created));
  }

  @override
  Future<void> viewStatus(String statusId) async {
    // ── Step 1: persist the view to Supabase (upsert, idempotent) ──────────
    await remote.viewStatus(statusId);

    // ── Step 2: update local OBX cache immediately so the ring indicator
    //    refreshes without waiting for the next remote sync ──────────────────
    local.markViewed(statusId: statusId, viewerId: _currentUserId);
  }

  @override
  Future<void> deleteStatus(String statusId) async {
    await remote.deleteStatus(statusId);
    local.deleteStatus(statusId);
  }

  @override
  void purgeExpired() => local.purgeExpired();

  // ── Private helpers ────────────────────────────────────────────────────────

  Future<void> _syncStatuses() async {
    try {
      final contactIds = await _fetchContactUserIds();
      final models = await remote.watchStatuses(contactIds).first;
      local.saveStatuses(StatusMapper.modelsToEntities(models));
    } catch (_) {}
  }

  Future<List<String>> _fetchContactUserIds() async {
    final rows = await supabase
        .from('contacts')
        .select('contact_user_id')
        .eq('owner_user_id', _currentUserId);

    return rows.map((r) => r['contact_user_id'] as String).toList();
  }
}
