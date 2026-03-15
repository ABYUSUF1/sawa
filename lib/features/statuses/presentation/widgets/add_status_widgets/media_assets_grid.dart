import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../riverpod/notifier/add_status_notifier/add_status_notifier.dart';
import '../../riverpod/notifier/add_status_notifier/add_status_state.dart';
import 'asset_cell.dart';

class MediaAssetsGrid extends StatelessWidget {
  final AddStatusState state;
  final AddStatusNotifier notifier;
  final ValueChanged<AssetEntity> onTap;
  final ValueChanged<AssetEntity> onLongTap;
  final ValueChanged<AssetEntity> onToggle;

  const MediaAssetsGrid({
    super.key,
    required this.state,
    required this.notifier,
    required this.onTap,
    required this.onLongTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    // Initial full-screen load — show skeleton grid
    if (state.isLoadingAssets && state.assets.isEmpty) {
      return _SkeletonGrid();
    }

    if (state.assets.isEmpty && !state.isLoadingAssets) {
      return _EmptyGrid(hasError: state.error != null);
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n is ScrollEndNotification &&
            n.metrics.pixels >= n.metrics.maxScrollExtent - 400) {
          notifier.loadMore();
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: state.assets.length,
            itemBuilder: (context, index) {
              final asset = state.assets[index];
              return AssetCell(
                key: ValueKey(asset.id),
                asset: asset,
                isSelected: state.isSelected(asset),
                selectionIndex: state.selectionIndex(asset),
                isMultiSelectMode: state.isMultiSelectMode,
                onTap: () =>
                    state.isMultiSelectMode ? onToggle(asset) : onTap(asset),
                onLongTap: () => onLongTap(asset),
              );
            },
          ),

          // Skeleton rows appended at the bottom while paginating
          if (state.isLoadingAssets)
            SliverToBoxAdapter(child: _SkeletonGrid(shrinkWrap: true)),
        ],
      ),
    );
  }
}

// ─── Skeleton placeholder grid ────────────────────────────────────────────────

class _SkeletonGrid extends StatelessWidget {
  final bool shrinkWrap;
  const _SkeletonGrid({this.shrinkWrap = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Skeletonizer(
      child: GridView.builder(
        shrinkWrap: shrinkWrap,
        physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
        padding: const EdgeInsets.all(2),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        // 9 cells = 3 full rows, enough to cover any screen
        itemCount: 9,
        itemBuilder: (_, __) => ColoredBox(color: cs.surfaceContainerHighest),
      ),
    );
  }
}

// ─── Empty state ──────────────────────────────────────────────────────────────

class _EmptyGrid extends StatelessWidget {
  final bool hasError;
  const _EmptyGrid({required this.hasError});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.photo_library_outlined,
            size: 52,
            color: cs.outlineVariant,
          ),
          const SizedBox(height: 12),
          Text(
            hasError ? 'Permission required' : 'No media found',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (hasError) ...[
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => PhotoManager.openSetting(),
              child: const Text('Open Settings'),
            ),
          ],
        ],
      ),
    );
  }
}
