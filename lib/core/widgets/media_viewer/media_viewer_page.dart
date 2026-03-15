import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../../../features/conversation/domain/entity/message_media_entity.dart';

/// Full-screen viewer for a media album.
/// Always prefers [MessageMediaEntity.localPath] when available —
/// no network needed for files already on the device.
class MediaViewerPage extends StatefulWidget {
  final List<MessageMediaEntity> items;
  final int initialIndex;

  const MediaViewerPage({
    super.key,
    required this.items,
    required this.initialIndex,
  });

  @override
  State<MediaViewerPage> createState() => _MediaViewerPageState();
}

class _MediaViewerPageState extends State<MediaViewerPage> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _pageController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: widget.items.length > 1
            ? Text(
                '${_currentIndex + 1} / ${widget.items.length}',
                style: const TextStyle(color: Colors.white, fontSize: 15),
              )
            : null,
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.items.length,
        onPageChanged: (i) => setState(() => _currentIndex = i),
        itemBuilder: (_, index) {
          final item = widget.items[index];
          return item.isVideo
              ? _VideoViewer(item: item)
              : _ImageViewer(item: item);
        },
      ),
    );
  }
}

// ── Image viewer ──────────────────────────────────────────────────────────────

class _ImageViewer extends StatelessWidget {
  final MessageMediaEntity item;

  const _ImageViewer({required this.item});

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 5.0,
      child: Center(
        child: Hero(tag: 'media_${item.id}', child: _buildImage()),
      ),
    );
  }

  Widget _buildImage() {
    // Local file on device — works fully offline
    if (item.localPath != null) {
      return Image.file(
        File(item.localPath!),
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _errorWidget(),
      );
    }

    // Remote — CachedNetworkImage serves from disk cache when offline
    return CachedNetworkImage(
      imageUrl: item.url,
      fit: BoxFit.contain,
      placeholder: (_, __) =>
          const Center(child: CircularProgressIndicator(color: Colors.white54)),
      errorWidget: (_, __, ___) => _offlineWidget(),
    );
  }

  Widget _errorWidget() => const Center(
    child: Icon(Icons.broken_image_rounded, color: Colors.white54, size: 48),
  );

  Widget _offlineWidget() => const Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.wifi_off_rounded, color: Colors.white54, size: 40),
        SizedBox(height: 10),
        Text(
          'Image unavailable offline',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    ),
  );
}

// ── Video viewer ──────────────────────────────────────────────────────────────

class _VideoViewer extends StatefulWidget {
  final MessageMediaEntity item;

  const _VideoViewer({required this.item});

  @override
  State<_VideoViewer> createState() => _VideoViewerState();
}

class _VideoViewerState extends State<_VideoViewer> {
  VideoPlayerController? _controller;
  bool _initialized = false;
  bool _initError = false;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    final VideoPlayerController c;

    // Local file — works fully offline
    if (widget.item.localPath != null) {
      c = VideoPlayerController.file(File(widget.item.localPath!));
    } else {
      c = VideoPlayerController.networkUrl(Uri.parse(widget.item.url));
    }

    _controller = c;
    try {
      await c.initialize();
    } catch (e) {
      debugPrint('_VideoViewer: init failed: $e');
      if (mounted) setState(() => _initError = true);
      return;
    }
    if (!mounted) return;
    setState(() => _initialized = true);
    c.play();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _toggleControls() => setState(() => _showControls = !_showControls);

  void _togglePlay() {
    final c = _controller;
    if (c == null) return;
    c.value.isPlaying ? c.pause() : c.play();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_initError) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, color: Colors.white54, size: 40),
            SizedBox(height: 12),
            Text(
              'Video unavailable offline',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      );
    }

    if (!_initialized || _controller == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white54),
      );
    }

    final c = _controller!;
    return GestureDetector(
      onTap: _toggleControls,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: AspectRatio(
              aspectRatio: c.value.aspectRatio,
              child: VideoPlayer(c),
            ),
          ),
          AnimatedOpacity(
            opacity: _showControls ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: _showControls
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        iconSize: 56,
                        icon: Icon(
                          c.value.isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_filled,
                          color: Colors.white,
                        ),
                        onPressed: _togglePlay,
                      ),
                      const SizedBox(height: 8),
                      _VideoProgressBar(controller: c),
                      const SizedBox(height: 32),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _VideoProgressBar extends StatefulWidget {
  final VideoPlayerController controller;

  const _VideoProgressBar({required this.controller});

  @override
  State<_VideoProgressBar> createState() => _VideoProgressBarState();
}

class _VideoProgressBarState extends State<_VideoProgressBar> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_rebuild);
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_rebuild);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pos = widget.controller.value.position;
    final dur = widget.controller.value.duration;
    final progress = dur.inMilliseconds == 0
        ? 0.0
        : pos.inMilliseconds / dur.inMilliseconds;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.white,
              inactiveTrackColor: Colors.white30,
              thumbColor: Colors.white,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: SliderComponentShape.noOverlay,
            ),
            child: Slider(
              value: progress.clamp(0.0, 1.0),
              onChanged: (v) {
                final ms = (dur.inMilliseconds * v).toInt();
                widget.controller.seekTo(Duration(milliseconds: ms));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _fmt(pos),
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
                Text(
                  _fmt(dur),
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
