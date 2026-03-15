import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/presentation/riverpod/providers/status_provider.dart';

import '../args/status_viewer_args.dart';
import '../widgets/status_viewer_widgets/status_page_content.dart';
import '../widgets/status_viewer_widgets/status_progress_bar.dart';
import '../widgets/status_viewer_widgets/status_viewer_header.dart';
import '../widgets/status_viewer_widgets/status_views_footer.dart';

// Auto-advance duration for image / text statuses (videos use their own duration)
const _kDefaultDuration = Duration(seconds: 5);

class StatusViewerView extends ConsumerStatefulWidget {
  final StatusViewerArgs args;
  const StatusViewerView({super.key, required this.args});

  @override
  ConsumerState<StatusViewerView> createState() => _StatusViewerViewState();
}

class _StatusViewerViewState extends ConsumerState<StatusViewerView>
    with TickerProviderStateMixin {
  // ── Derived from args ────────────────────────────────────────────────────
  late final List<StatusEntity> _statuses;
  late final bool _isOwnStatus;
  late final String? _currentUserId;
  late final String _displayName;
  late final String? _profileImage;

  // ── State ────────────────────────────────────────────────────────────────
  int _currentIndex = 0;
  bool _isPaused = false;

  // ── Animation ────────────────────────────────────────────────────────────
  late AnimationController _progressCtrl;

  @override
  void initState() {
    super.initState();

    // ── Unpack args ─────────────────────────────────────────────────────────
    switch (widget.args) {
      case StatusViewerArgsOwn(:final statuses):
        _statuses = statuses;
        _isOwnStatus = true;
        _currentUserId = null;
        _displayName = 'My Status';
        _profileImage = null;

      case StatusViewerArgsContact(
        :final group,
        :final currentUserId,
        :final startIndex,
      ):
        _statuses = group.statuses;
        _isOwnStatus = false;
        _currentUserId = currentUserId;
        _displayName = group.contactName ?? group.userId;
        _profileImage = group.profileImage;
        _currentIndex = startIndex.clamp(0, group.statuses.length - 1);
    }

    _progressCtrl = AnimationController(
      vsync: this,
      duration: _kDefaultDuration,
    )..addStatusListener(_onProgressEnd);

    // Kick off the first status
    WidgetsBinding.instance.addPostFrameCallback((_) => _startCurrent());
  }

  @override
  void dispose() {
    _progressCtrl.dispose();
    super.dispose();
  }

  // ── Progress lifecycle ───────────────────────────────────────────────────

  void _startCurrent() {
    _progressCtrl.stop();
    _progressCtrl.reset();

    // Mark current status as viewed (fire-and-forget for contacts)
    if (!_isOwnStatus && _currentUserId != null) {
      final status = _statuses[_currentIndex];
      if (!status.isViewedBy(_currentUserId)) {
        ref.read(statusActionsProvider.notifier).viewStatus(status.id);
      }
    }

    // Videos call _setVideoDuration once their controller is ready;
    // images/text start immediately at the default duration.
    final isVideo = _statuses[_currentIndex].mediaType.name == 'video';
    if (!isVideo) _progressCtrl.forward();
  }

  /// Called by _VideoContent once the player is initialized.
  void _setVideoDuration(Duration duration) {
    if (!mounted) return;
    _progressCtrl.duration = duration > Duration.zero
        ? duration
        : _kDefaultDuration;
    if (!_isPaused) _progressCtrl.forward();
  }

  void _onProgressEnd(AnimationStatus status) {
    if (status == AnimationStatus.completed) _next();
  }

  // ── Navigation ────────────────────────────────────────────────────────────

  void _next() {
    if (_currentIndex < _statuses.length - 1) {
      setState(() => _currentIndex++);
      _progressCtrl.duration = _kDefaultDuration; // reset; video will override
      _startCurrent();
    } else {
      context.pop(); // all statuses consumed
    }
  }

  void _previous() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
      _progressCtrl.duration = _kDefaultDuration;
      _startCurrent();
    } else {
      // Already at first — restart current
      _progressCtrl.reset();
      _progressCtrl.forward();
    }
  }

  // ── Pause / resume ────────────────────────────────────────────────────────

  void _pause() {
    if (_isPaused) return;
    _isPaused = true;
    _progressCtrl.stop();
  }

  void _resume() {
    if (!_isPaused) return;
    _isPaused = false;
    _progressCtrl.forward(from: _progressCtrl.value);
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) {
      final h = dt.hour;
      final m = dt.minute.toString().padLeft(2, '0');
      final period = h >= 12 ? 'PM' : 'AM';
      final display = h > 12 ? h - 12 : (h == 0 ? 12 : h);
      return '$display:$m $period';
    }
    return 'Yesterday';
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final status = _statuses[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        // Long press → pause
        onLongPressStart: (_) => _pause(),
        onLongPressEnd: (_) => _resume(),
        // Vertical drag down → dismiss
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity != null &&
              details.primaryVelocity! > 300) {
            context.pop();
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Full-screen content ─────────────────────────────────────
            StatusPageContent(
              key: ValueKey('${status.id}_$_currentIndex'),
              status: status,
              onVideoReady: _setVideoDuration,
            ),

            // ── Tap zones (left = previous, right = next) ───────────────
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _previous,
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _next,
                  ),
                ),
              ],
            ),

            // ── Top overlay: progress bars + header ─────────────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StatusProgressBars(
                        count: _statuses.length,
                        currentIndex: _currentIndex,
                        controller: _progressCtrl,
                      ),
                      const SizedBox(height: 10),
                      StatusViewerHeader(
                        name: _displayName,
                        profileImage: _profileImage,
                        timeAgo: _formatTime(status.createdAt),
                        isOwnStatus: _isOwnStatus,
                        onClose: () => context.pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom overlay: views footer (own statuses only) ────────
            if (_isOwnStatus)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black54, Colors.transparent],
                    ),
                  ),
                  child: StatusViewsFooter(status: status),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
