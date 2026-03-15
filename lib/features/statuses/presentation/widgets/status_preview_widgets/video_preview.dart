import 'dart:io';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_player/video_player.dart';
import 'play_pause_overlay.dart';

/// Video player page.
///
/// [AutomaticKeepAliveClientMixin] keeps the controller alive while the user
/// swipes to an adjacent page and back — without it the video would restart
/// from scratch every time this page is revisited in the PageView.
class VideoPreview extends StatefulWidget {
  final AssetEntity asset;
  const VideoPreview({super.key, required this.asset});

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview>
    with AutomaticKeepAliveClientMixin {
  VideoPlayerController? _controller;
  bool _loading = true;
  bool _hasError = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      final file = await widget.asset.file;
      if (!mounted || file == null) return;

      final controller = VideoPlayerController.file(File(file.path));
      await controller.initialize();
      if (!mounted) {
        controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _loading = false;
      });

      controller
        ..setLooping(true)
        ..play();
    } catch (_) {
      if (mounted)
        setState(() {
          _loading = false;
          _hasError = true;
        });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlay() {
    final c = _controller;
    if (c == null) return;
    c.value.isPlaying ? c.pause() : c.play();
  }

  @override
  Widget build(BuildContext context) {
    // Required by AutomaticKeepAliveClientMixin
    super.build(context);

    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (_hasError || _controller == null) {
      return const Center(
        child: Icon(
          Icons.videocam_off_rounded,
          color: Colors.white54,
          size: 48,
        ),
      );
    }

    final controller = _controller!;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video frame — RepaintBoundary so progress bar scrubbing
        // doesn't repaint the video surface
        RepaintBoundary(
          child: Center(
            child: AspectRatio(
              aspectRatio: controller.value.aspectRatio,
              child: VideoPlayer(controller),
            ),
          ),
        ),

        PlayPauseOverlay(controller: controller, onTap: _togglePlay),

        // Progress bar — uses ValueListenableBuilder internally in video_player
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: VideoProgressIndicator(
            controller,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: Colors.white,
              bufferedColor: Colors.white30,
              backgroundColor: Colors.white10,
            ),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
        ),
      ],
    );
  }
}
