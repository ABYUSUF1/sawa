import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class ImagePreview extends StatelessWidget {
  final AssetEntity asset;
  const ImagePreview({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      minScale: 1,
      maxScale: 4,
      child: Center(
        child: Image(
          image: AssetEntityImageProvider(asset, isOriginal: true),
          fit: BoxFit.contain,
          // Prevents blank flash if the provider identity changes
          gaplessPlayback: true,
          errorBuilder: (_, __, ___) => const Center(
            child: Icon(
              Icons.broken_image_outlined,
              color: Colors.white54,
              size: 48,
            ),
          ),
        ),
      ),
    );
  }
}
