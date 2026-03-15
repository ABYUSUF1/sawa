import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sawa/features/conversation/presentation/riverpod/notifier/active_audio/active_audio_id_provider.dart';
import '../../../domain/entity/message_entity.dart';
import '../../../domain/entity/message_metadata_entity.dart';
import 'audio_seek_bar.dart';
import 'message_metadata_row.dart';

class AudioMessageContent extends ConsumerStatefulWidget {
  final MessageEntity message;
  final Color activeColor;
  final bool isMine;
  final String currentUserId;

  const AudioMessageContent({
    super.key,
    required this.message,
    required this.activeColor,
    required this.isMine,
    required this.currentUserId,
  });

  @override
  ConsumerState<AudioMessageContent> createState() =>
      _AudioMessageContentState();
}

class _AudioMessageContentState extends ConsumerState<AudioMessageContent> {
  AudioPlayer? _player;
  double _progress = 0.0;
  bool _isPlaying = false;
  bool _isScrubbing = false;
  Duration _elapsed = Duration.zero;
  StreamSubscription? _posSub;
  StreamSubscription? _stateSub;

  /// Tracks the content URL/path that the player currently has loaded.
  /// Used to detect when the source changes (e.g. optimistic → server URL).
  String? _loadedContent;

  /// True while the player is being set up (loading source).
  bool _isLoading = false;

  /// True if loading the audio source failed (e.g. file not found).
  bool _hasError = false;

  @override
  void didUpdateWidget(covariant AudioMessageContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    // When the message content changes (optimistic local path → server URL,
    // or widget recycled for a different voice note), reset and mark as
    // needing reload on next play tap.
    if (oldWidget.message.content != widget.message.content ||
        oldWidget.message.id != widget.message.id) {
      _resetPlayer();
    }
  }

  /// Resets player state without disposing. Next play tap will reload.
  void _resetPlayer() {
    _posSub?.cancel();
    _stateSub?.cancel();
    _posSub = null;
    _stateSub = null;
    _player?.stop();
    _loadedContent = null;
    _hasError = false;
    _isLoading = false;
    if (mounted) {
      setState(() {
        _progress = 0.0;
        _elapsed = Duration.zero;
        _isPlaying = false;
        _isScrubbing = false;
      });
    }
  }

  /// Lazily creates the player and loads the audio source.
  /// Returns true if the player is ready to play.
  Future<bool> _ensurePlayerReady() async {
    final content = widget.message.content;

    // Already loaded with the current content — ready to go.
    if (_player != null && _loadedContent == content && !_hasError) {
      return true;
    }

    if (_isLoading) return false; // Already loading, ignore duplicate taps.

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      // Cancel old subscriptions if reloading for a new source.
      _posSub?.cancel();
      _stateSub?.cancel();

      _player ??= AudioPlayer();
      final player = _player!;

      if (content.startsWith('http')) {
        await player.setUrl(content);
      } else {
        // Check if local file still exists before trying to load it.
        final file = File(content);
        if (!await file.exists()) {
          debugPrint('Audio file not found: $content');
          if (mounted) {
            setState(() {
              _hasError = true;
              _isLoading = false;
            });
          }
          return false;
        }
        await player.setFilePath(content);
      }

      _loadedContent = content;

      _posSub = player.positionStream.listen((pos) {
        final total = player.duration ?? Duration.zero;
        if (total.inMilliseconds > 0 && mounted && !_isScrubbing) {
          setState(() {
            _elapsed = pos;
            _progress = pos.inMilliseconds / total.inMilliseconds;
          });
        }
      });

      _stateSub = player.playerStateStream.listen((state) {
        if (mounted) {
          setState(() {
            _isPlaying = state.playing;
            if (state.processingState == ProcessingState.completed) {
              _progress = 0.0;
              _elapsed = Duration.zero;
              player.seek(Duration.zero);
              player.pause();
              if (ref.read(activeAudioIdProvider) == widget.message.id) {
                ref.read(activeAudioIdProvider.notifier).state = null;
              }
            }
          });
        }
      });

      if (mounted) {
        setState(() => _isLoading = false);
      }
      return true;
    } catch (e) {
      debugPrint('Audio Error: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
      return false;
    }
  }

  Future<void> _onPlayPauseToggle() async {
    if (_isPlaying) {
      _player?.pause();
      ref.read(activeAudioIdProvider.notifier).state = null;
      return;
    }

    // Lazy init: load the source on first play tap.
    final ready = await _ensurePlayerReady();
    if (!ready || !mounted) return;

    ref.read(activeAudioIdProvider.notifier).state = widget.message.id;
    _player!.play();
  }

  /// Called continuously while the finger drags — update UI only, no seek yet.
  void _onScrub(double progress) {
    final total = _player?.duration ?? Duration.zero;
    setState(() {
      _isScrubbing = true;
      _progress = progress;
      _elapsed = Duration(
        milliseconds: (progress * total.inMilliseconds).round(),
      );
    });
  }

  /// Called on finger-up — commit the seek to the player.
  void _onScrubEnd(double progress) async {
    final player = _player;
    if (player == null) {
      // Player not loaded yet — load it and seek.
      setState(() => _isScrubbing = false);
      final ready = await _ensurePlayerReady();
      if (!ready || !mounted) return;
      final total = _player!.duration ?? Duration.zero;
      final target = Duration(
        milliseconds: (progress * total.inMilliseconds).round(),
      );
      _player!.seek(target);
      ref.read(activeAudioIdProvider.notifier).state = widget.message.id;
      _player!.play();
      return;
    }

    final total = player.duration ?? Duration.zero;
    final target = Duration(
      milliseconds: (progress * total.inMilliseconds).round(),
    );
    player.seek(target);
    setState(() => _isScrubbing = false);

    if (!_isPlaying) {
      ref.read(activeAudioIdProvider.notifier).state = widget.message.id;
      player.play();
    }
  }

  @override
  void dispose() {
    _posSub?.cancel();
    _stateSub?.cancel();
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(activeAudioIdProvider, (previous, next) {
      if (next != widget.message.id && _isPlaying) {
        _player?.pause();
      }
    });

    final theme = Theme.of(context);
    final metadata = widget.message.metadata;
    final List<double> samples = (metadata is AudioMetadata)
        ? metadata.waveform
        : List.filled(30, 0.1);

    return SizedBox(
      width: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: widget.isMine
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.surfaceContainerHigh,
              foregroundColor: widget.isMine
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurface,
            ),
            onPressed: _hasError ? null : _onPlayPauseToggle,
            icon: _isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: widget.isMine
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurface,
                    ),
                  )
                : _hasError
                ? Icon(
                    Icons.error_outline_rounded,
                    size: 36,
                    color: theme.colorScheme.error,
                  )
                : Icon(
                    _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    size: 36,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                AudioSeekBar(
                  samples: samples,
                  progress: _progress,
                  activeColor: widget.activeColor,
                  inactiveColor: widget.activeColor.withValues(alpha: 0.2),
                  onSeek: _onScrub,
                  onSeekEnd: _onScrubEnd,
                ),
                const SizedBox(height: 6),
                MessageMetadataRow(
                  message: widget.message,
                  isMine: widget.isMine,
                  currentUserId: widget.currentUserId,
                  showDuration: true,
                  elapsed:
                      (_isPlaying || _elapsed > Duration.zero || _isScrubbing)
                      ? _elapsed
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
