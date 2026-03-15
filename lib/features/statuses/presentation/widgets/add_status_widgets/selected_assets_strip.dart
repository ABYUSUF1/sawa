import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class SelectedAssetsStrip extends StatelessWidget {
  final List<AssetEntity> assets;
  final ValueChanged<AssetEntity> onRemove;
  final VoidCallback onNext;

  const SelectedAssetsStrip({
    super.key,
    required this.assets,
    required this.onRemove,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ColoredBox(
      color: cs.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 72,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  // Let Flutter reuse existing elements when list changes
                  itemCount: assets.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, index) {
                    final asset = assets[index];
                    return _StripThumb(
                      key: ValueKey(asset.id),
                      asset: asset,
                      index: index + 1,
                      onRemove: () => onRemove(asset),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: onNext,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Next  ·  ${assets.length} ${assets.length == 1 ? 'item' : 'items'}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _StripThumb extends StatelessWidget {
  final AssetEntity asset;
  final int index;
  final VoidCallback onRemove;

  const _StripThumb({
    super.key,
    required this.asset,
    required this.index,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Thumbnail — wrapped in RepaintBoundary so remove-button tap
        // doesn't trigger a re-decode of the image
        RepaintBoundary(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 66,
              height: 66,
              child: Image(
                image: AssetEntityImageProvider(
                  asset,
                  isOriginal: false,
                  thumbnailSize: const ThumbnailSize.square(150),
                ),
                fit: BoxFit.cover,
                gaplessPlayback: true,
              ),
            ),
          ),
        ),

        // Order badge
        Positioned(
          bottom: 4,
          left: 4,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: cs.primary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              '$index',
              style: TextStyle(
                color: cs.onPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),

        // Remove button
        Positioned(
          top: -6,
          right: -6,
          child: GestureDetector(
            onTap: onRemove,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: cs.error,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Icon(Icons.close_rounded, size: 12, color: cs.onError),
            ),
          ),
        ),
      ],
    );
  }
}
