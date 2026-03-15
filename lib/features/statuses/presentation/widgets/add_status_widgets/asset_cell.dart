import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class AssetCell extends StatelessWidget {
  final AssetEntity asset;
  final bool isSelected;
  final int selectionIndex;
  final bool isMultiSelectMode;
  final VoidCallback onTap;
  final VoidCallback onLongTap;

  const AssetCell({
    super.key,
    required this.asset,
    required this.isSelected,
    required this.selectionIndex,
    required this.isMultiSelectMode,
    required this.onTap,
    required this.onLongTap,
  });

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isVideo = asset.type == AssetType.video;

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Thumbnail ─────────────────────────────────────────────────
          // RepaintBoundary isolates the image from badge/overlay repaints
          RepaintBoundary(
            child: Image(
              image: AssetEntityImageProvider(
                asset,
                isOriginal: false,
                thumbnailSize: const ThumbnailSize.square(300),
              ),
              fit: BoxFit.cover,
              // gaplessPlayback prevents flicker when the same asset reloads
              gaplessPlayback: true,
              frameBuilder: (_, child, frame, wasSync) {
                if (wasSync || frame != null) return child;
                return Container(color: cs.surfaceContainerHighest);
              },
              errorBuilder: (_, __, ___) => Container(
                color: cs.surfaceContainerHighest,
                child: Icon(
                  Icons.broken_image_outlined,
                  color: cs.outline,
                  size: 24,
                ),
              ),
            ),
          ),

          // ── Selection dim overlay ─────────────────────────────────────
          // Kept outside RepaintBoundary so it animates without re-decoding the image
          AnimatedOpacity(
            opacity: isSelected ? 0.3 : 0,
            duration: const Duration(milliseconds: 150),
            child: ColoredBox(color: cs.primary),
          ),

          // ── Video duration badge ──────────────────────────────────────
          if (isVideo)
            Positioned(
              bottom: 5,
              left: 5,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.play_circle_filled_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    _formatDuration(asset.videoDuration),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
                    ),
                  ),
                ],
              ),
            ),

          // ── Selection badge ───────────────────────────────────────────
          if (isMultiSelectMode)
            Positioned(
              top: 6,
              right: 6,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: CurvedAnimation(
                    parent: anim,
                    curve: Curves.easeOutBack,
                  ),
                  child: child,
                ),
                child: isSelected
                    ? Container(
                        key: const ValueKey('sel'),
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: cs.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '$selectionIndex',
                          style: TextStyle(
                            color: cs.onPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    : Container(
                        key: const ValueKey('unsel'),
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.8),
                            width: 2,
                          ),
                        ),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
