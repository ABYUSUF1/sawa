import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sawa/core/utils/enums/status_media_type.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:video_player/video_player.dart';

/// Routes to the correct content widget based on [status.mediaType].
/// [onVideoReady] fires with the video duration once the player is initialized
/// so the parent can set the correct auto-advance duration.
class StatusPageContent extends StatelessWidget {
  final StatusEntity status;
  final ValueChanged<Duration>? onVideoReady;

  const StatusPageContent({super.key, required this.status, this.onVideoReady});

  @override
  Widget build(BuildContext context) {
    return switch (status.mediaType) {
      StatusMediaType.image => _ImageContent(url: status.mediaUrl),
      StatusMediaType.video => _VideoContent(
        url: status.mediaUrl,
        onReady: onVideoReady,
      ),
      StatusMediaType.text => _TextContent(
        text: status.textContent ?? '',
        backgroundColor: _parseColor(status.backgroundColor),
      ),
    };
  }

  Color _parseColor(String? hex) {
    if (hex == null) return const Color(0xFF1565C0);
    try {
      return Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));
    } catch (_) {
      return const Color(0xFF1565C0);
    }
  }
}

// ── Image ─────────────────────────────────────────────────────────────────────

class _ImageContent extends StatelessWidget {
  final String? url;
  const _ImageContent({required this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null) {
      return const Center(
        child: Icon(
          Icons.broken_image_outlined,
          color: Colors.white54,
          size: 48,
        ),
      );
    }

    // Support both remote URLs and local file paths (e.g. just after creation)
    final isLocal = !url!.startsWith('http');
    return RepaintBoundary(
      child: InteractiveViewer(
        child: Center(
          child: isLocal
              ? Image.file(
                  File(url!),
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                )
              : Image.network(
                  url!,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: progress.expectedTotalBytes != null
                            ? progress.cumulativeBytesLoaded /
                                  progress.expectedTotalBytes!
                            : null,
                        color: Colors.white,
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white54,
                      size: 48,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

// ── Video ─────────────────────────────────────────────────────────────────────

class _VideoContent extends StatefulWidget {
  final String? url;
  final ValueChanged<Duration>? onReady;
  const _VideoContent({required this.url, this.onReady});

  @override
  State<_VideoContent> createState() => _VideoContentState();
}

class _VideoContentState extends State<_VideoContent>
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
    final url = widget.url;
    if (url == null) {
      setState(() {
        _loading = false;
        _hasError = true;
      });
      return;
    }

    try {
      final isLocal = !url.startsWith('http');
      final controller = isLocal
          ? VideoPlayerController.file(File(url))
          : VideoPlayerController.networkUrl(Uri.parse(url));

      await controller.initialize();
      if (!mounted) {
        controller.dispose();
        return;
      }

      widget.onReady?.call(controller.value.duration);

      setState(() {
        _controller = controller;
        _loading = false;
      });
      controller.setLooping(true);
      controller.play();
    } catch (_) {
      if (mounted)
        setState(() {
          _loading = false;
          _hasError = true;
        });
    }
  }

  void pause() => _controller?.pause();
  void play() => _controller?.play();

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

    return RepaintBoundary(
      child: Center(
        child: AspectRatio(
          aspectRatio: _controller!.value.aspectRatio,
          child: VideoPlayer(_controller!),
        ),
      ),
    );
  }
}

// ── Text ──────────────────────────────────────────────────────────────────────

class _TextContent extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  const _TextContent({required this.text, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w600,
              height: 1.3,
              letterSpacing: -0.3,
            ),
          ),
        ),
      ),
    );
  }
}
