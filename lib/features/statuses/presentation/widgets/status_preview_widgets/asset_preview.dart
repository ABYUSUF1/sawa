import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sawa/features/statuses/presentation/widgets/status_preview_widgets/image_preview.dart';
import 'package:sawa/features/statuses/presentation/widgets/status_preview_widgets/video_preview.dart';

/// Routes to [ImagePreviewPage] or [VideoPreviewPage] based on asset type.
/// Wrapped in [RepaintBoundary] so each page repaints independently while
/// swiping through the [PageView].
class AssetPreview extends StatelessWidget {
  final AssetEntity asset;
  const AssetPreview({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: asset.type == AssetType.video
          ? VideoPreview(asset: asset)
          : ImagePreview(asset: asset),
    );
  }
}
