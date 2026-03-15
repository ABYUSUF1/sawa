import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Semi-transparent play/pause icon that briefly appears on tap then fades.
/// Uses [ValueListenableBuilder] so only the icon itself re-renders when the
/// player state changes — no setState on the parent page.
class PlayPauseOverlay extends StatefulWidget {
  final VideoPlayerController controller;
  final VoidCallback onTap;
  const PlayPauseOverlay({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  State<PlayPauseOverlay> createState() => _PlayPauseOverlayState();
}

class _PlayPauseOverlayState extends State<PlayPauseOverlay> {
  bool _visible = false;

  void _show() {
    setState(() => _visible = true);
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _visible = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onTap();
        _show();
      },
      child: AnimatedOpacity(
        opacity: _visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: ColoredBox(
          color: Colors.black26,
          child: Center(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                // ValueListenableBuilder: only the Icon widget re-renders
                // when playing state changes, not the whole overlay
                child: ValueListenableBuilder<VideoPlayerValue>(
                  valueListenable: widget.controller,
                  builder: (_, value, __) => Icon(
                    value.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
