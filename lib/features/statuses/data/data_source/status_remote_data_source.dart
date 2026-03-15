import 'package:sawa/core/constants/supabase_tables.dart';
import 'package:sawa/features/statuses/data/models/status_model/status_model.dart';
import 'package:sawa/features/statuses/data/models/status_view_model.dart/status_view_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StatusRemoteDataSource {
  final SupabaseClient _client;

  StatusRemoteDataSource({required SupabaseClient client}) : _client = client;

  // ── Streams ────────────────────────────────────────────────────────────────

  /// Watches all non-expired statuses for [contactUserIds] + current user.
  /// Realtime events come from the real table; data is fetched from the view
  /// so contact_name / profile_image are always resolved.
  Stream<List<StatusModel>> watchStatuses(List<String> contactUserIds) {
    final currentUser = _requireCurrentUser();
    final watchedIds = [...contactUserIds, currentUser];

    return _client
        .from(SupabaseTables.statuses)
        .stream(primaryKey: ['id'])
        .asyncMap((_) async {
          final rows = await _client
              .from(SupabaseTables.statusFeedView)
              .select()
              .inFilter('user_id', watchedIds)
              .gt('expires_at', DateTime.now().toIso8601String())
              .order('created_at', ascending: false);

          return rows.map((r) => StatusModel.fromJson(r)).toList();
        });
  }

  /// Watches who has viewed the current user's own statuses.
  /// Realtime events come from status_views table; data from status_viewer_view.
  Stream<List<StatusViewModel>> watchMyStatusViews() {
    final currentUser = _requireCurrentUser();

    return _client
        // status_views is the real table that receives Realtime events
        .from(SupabaseTables.statusViews)
        .stream(primaryKey: ['status_id', 'viewer_id'])
        .asyncMap((_) async {
          // Step 1 — find IDs of own non-expired statuses
          final myStatuses = await _client
              .from(SupabaseTables.statuses)
              .select('id')
              .eq('user_id', currentUser)
              .gt('expires_at', DateTime.now().toIso8601String());

          if (myStatuses.isEmpty) return <StatusViewModel>[];

          final myStatusIds = myStatuses.map((r) => r['id'] as String).toList();

          // Step 2 — fetch views for those statuses from the view
          final rows = await _client
              .from(SupabaseTables.statusViewerView)
              .select()
              .inFilter('status_id', myStatusIds)
              .order('viewed_at', ascending: false);

          return rows.map((r) => StatusViewModel.fromJson(r)).toList();
        });
  }

  // ── Mutations ──────────────────────────────────────────────────────────────

  /// Creates a status and returns the enriched row from status_feed_view.
  Future<StatusModel> createStatus(StatusModel status) async {
    // Build the insert map manually — only columns that exist on the
    // statuses table. Excludes: id (DB generates), contact_name,
    // profile_image (view-only), created_at (DB default: now()).
    final insertMap = <String, dynamic>{
      'user_id': _requireCurrentUser(), // always from the live session
      'media_type': status.mediaType.name,
      'expires_at': status.expiresAt.toIso8601String(),
      'metadata': status.metadata,
      if (status.mediaUrl != null) 'media_url': status.mediaUrl,
      if (status.textContent != null) 'text_content': status.textContent,
      if (status.backgroundColor != null)
        'background_color': status.backgroundColor,
    };

    // Insert into real table → get generated id back
    final inserted = await _client
        .from(SupabaseTables.statuses)
        .insert(insertMap)
        .select('id')
        .single();

    // Re-fetch from the view so contact_name / profile_image are populated
    final row = await _client
        .from(SupabaseTables.statusFeedView)
        .select()
        .eq('id', inserted['id'] as String)
        .single();

    return StatusModel.fromJson(row);
  }

  /// Records that the current user viewed [statusId].
  /// Idempotent — duplicate views are silently ignored.
  Future<void> viewStatus(String statusId) async {
    await _client
        .from(SupabaseTables.statusViews)
        .upsert(
          {
            'status_id': statusId,
            'viewer_id': _requireCurrentUser(),
            'viewed_at': DateTime.now().toIso8601String(),
          },
          onConflict: 'status_id,viewer_id',
          ignoreDuplicates: true,
        );
  }

  Future<void> deleteStatus(String statusId) async {
    await _client
        .from(SupabaseTables.statuses)
        .delete()
        .eq('id', statusId)
        .eq('user_id', _requireCurrentUser());
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  String _requireCurrentUser() => _client.auth.currentUser!.id;
}
