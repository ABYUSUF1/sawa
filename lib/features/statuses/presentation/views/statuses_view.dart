import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../args/status_viewer_args.dart';
import '../riverpod/providers/status_provider.dart';
import '../widgets/status_widgets/status_app_bar.dart';
import '../widgets/status_widgets/status_tile.dart';

class StatusesView extends ConsumerWidget {
  const StatusesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(statusFeedProvider);
    final myStatusesAsync = ref.watch(myStatusesProvider);
    final currentUserId = Supabase.instance.client.auth.currentUser!.id;

    return CustomScrollView(
      slivers: [
        const StatusAppBar(),

        // ── My Status ─────────────────────────────────────────────────────
        _buildHeader(context, 'My Status'),
        SliverToBoxAdapter(
          child: myStatusesAsync.when(
            loading: () => StatusTile.myStatus(
              onTap: () => context.pushNamed(AppRouteNames.addStatus),
            ),
            error: (_, __) => StatusTile.myStatus(
              onTap: () => context.pushNamed(AppRouteNames.addStatus),
            ),
            data: (myStatuses) => StatusTile.myStatus(
              totalStatus: myStatuses.length,
              viewedStatus: myStatuses.length, // own ring always grey
              onTap: myStatuses.isEmpty
                  ? () => context.pushNamed(AppRouteNames.addStatus)
                  : () => context.pushNamed(
                      AppRouteNames.statusViewer,
                      extra: StatusViewerArgs.own(statuses: myStatuses),
                    ),
            ),
          ),
        ),

        const SliverToBoxAdapter(
          child: Divider(height: 32, indent: 16, endIndent: 16),
        ),

        // ── Contact Statuses ───────────────────────────────────────────────
        feedAsync.when(
          loading: () => const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => SliverFillRemaining(
            child: Center(
              child: Text(
                'Failed to load statuses',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ),
          data: (groups) {
            final recent = groups
                .where((g) => g.hasUnViewedBy(currentUserId))
                .toList();
            final viewed = groups
                .where((g) => !g.hasUnViewedBy(currentUserId))
                .toList();

            return SliverMainAxisGroup(
              slivers: [
                if (recent.isNotEmpty) ...[
                  _buildHeader(context, 'Recent Updates'),
                  SliverList.builder(
                    itemCount: recent.length,
                    itemBuilder: (_, i) => _ContactTile(
                      group: recent[i],
                      currentUserId: currentUserId,
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: Divider(height: 32, indent: 16, endIndent: 16),
                  ),
                ],
                if (viewed.isNotEmpty) ...[
                  _buildHeader(context, 'Viewed Updates'),
                  SliverList.builder(
                    itemCount: viewed.length,
                    itemBuilder: (_, i) => _ContactTile(
                      group: viewed[i],
                      currentUserId: currentUserId,
                    ),
                  ),
                ],
                if (groups.isEmpty)
                  const SliverFillRemaining(
                    child: Center(child: Text('No recent updates')),
                  ),
              ],
            );
          },
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, String title) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      sliver: SliverToBoxAdapter(
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

// ── Contact tile ──────────────────────────────────────────────────────────────

class _ContactTile extends ConsumerWidget {
  const _ContactTile({required this.group, required this.currentUserId});

  final UserStatusGroupEntity group;
  final String currentUserId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewedCount = group.statuses
        .where((s) => s.isViewedBy(currentUserId))
        .length;

    return StatusTile(
      name: group.contactName ?? group.userId,
      time: _formatTime(group.latest.createdAt),
      totalStatus: group.statuses.length,
      viewedStatus: viewedCount,
      profileImage: group.profileImage,
      onTap: () => _openViewer(context, ref),
    );
  }

  void _openViewer(BuildContext context, WidgetRef ref) {
    // Find the first unviewed status — the viewer should open at that index
    final firstUnViewed = group.statuses
        .where((s) => !s.isViewedBy(currentUserId))
        .firstOrNull;

    // Fire-and-forget: mark the first unviewed status immediately
    if (firstUnViewed != null) {
      ref.read(statusActionsProvider.notifier).viewStatus(firstUnViewed.id);
    }

    context.pushNamed(
      AppRouteNames.statusViewer,
      extra: StatusViewerArgs.contact(
        group: group,
        currentUserId: currentUserId,
        startIndex: firstUnViewed != null
            ? group.statuses.indexOf(firstUnViewed)
            : 0,
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) {
      final h = dt.hour;
      final m = dt.minute.toString().padLeft(2, '0');
      final period = h >= 12 ? 'PM' : 'AM';
      final display = h > 12 ? h - 12 : (h == 0 ? 12 : h);
      return '$display:$m $period';
    }
    return 'Yesterday';
  }
}
