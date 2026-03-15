import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/core/utils/enums/status_media_type.dart';
import 'package:sawa/features/statuses/presentation/riverpod/providers/status_provider.dart';
import '../widgets/status_preview_widgets/asset_preview.dart';
import '../widgets/status_preview_widgets/caption_bar.dart';
import '../widgets/status_preview_widgets/page_dot_indicator.dart';

class StatusPreviewView extends ConsumerStatefulWidget {
  final List<AssetEntity> assets;
  const StatusPreviewView({super.key, required this.assets});

  @override
  ConsumerState<StatusPreviewView> createState() => _StatusPreviewViewState();
}

class _StatusPreviewViewState extends ConsumerState<StatusPreviewView> {
  late final PageController _pageController;
  late final TextEditingController _captionController;
  late final FocusNode _captionFocus;
  late final ValueNotifier<int> _currentIndex;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _captionController = TextEditingController();
    _captionFocus = FocusNode();
    _currentIndex = ValueNotifier(0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _captionController.dispose();
    _captionFocus.dispose();
    _currentIndex.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    _captionFocus.unfocus();

    final caption = _captionController.text.trim();
    final notifier = ref.read(statusActionsProvider.notifier);

    // Convert each AssetEntity to a File, then create one StatusEntity per asset
    // They are created sequentially so each gets a distinct createdAt timestamp
    // which preserves the user's selection order in the feed.
    for (final asset in widget.assets) {
      final file = await asset.file;
      if (file == null) continue;

      final isVideo = asset.type == AssetType.video;
      final status = StatusEntity(
        id: '',
        userId: '', // repo fills from current session
        mediaType: isVideo ? StatusMediaType.video : StatusMediaType.image,
        createdAt: DateTime.now(),
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
        mediaUrl: file.path, // repo uploads and replaces with remote URL
        textContent: caption.isEmpty ? null : caption,
        metadata: isVideo
            ? {'duration_seconds': asset.videoDuration.inSeconds}
            : const {},
      );

      await notifier.createStatus(status);

      // Abort remaining uploads if one fails
      if (!mounted) return;
      final actionState = ref.read(statusActionsProvider);
      if (actionState.hasError) break;
    }

    if (!mounted) return;

    final finalState = ref.read(statusActionsProvider);
    if (finalState.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(finalState.error.toString()),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Pop all the way back to the status feed
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.assets.length;

    // Watch isSending to disable the send button and show progress
    final isSending = ref.watch(
      statusActionsProvider.select((s) => s.isLoading),
    );

    return GestureDetector(
      onTap: _captionFocus.unfocus,
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
            ),
            onPressed: isSending ? null : () => context.pop(),
          ),
          title: total > 1
              ? ValueListenableBuilder<int>(
                  valueListenable: _currentIndex,
                  builder: (_, index, __) => Text(
                    '${index + 1} / $total',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : null,
          centerTitle: true,
          // Upload progress bar replaces the status bar area when sending
          bottom: isSending
              ? const PreferredSize(
                  preferredSize: Size.fromHeight(3),
                  child: LinearProgressIndicator(
                    backgroundColor: Colors.white24,
                    color: Colors.white,
                  ),
                )
              : null,
        ),
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: total,
                physics: isSending
                    ? const NeverScrollableScrollPhysics()
                    : null,
                onPageChanged: (i) => _currentIndex.value = i,
                itemBuilder: (_, index) => AssetPreview(
                  key: ValueKey(widget.assets[index].id),
                  asset: widget.assets[index],
                ),
              ),
            ),

            if (total > 1)
              ValueListenableBuilder<int>(
                valueListenable: _currentIndex,
                builder: (_, index, __) =>
                    PageDotIndicator(total: total, currentIndex: index),
              ),

            CaptionBar(
              captionController: _captionController,
              focusNode: _captionFocus,
              isSending: isSending,
              onSend: _send,
            ),
          ],
        ),
      ),
    );
  }
}
