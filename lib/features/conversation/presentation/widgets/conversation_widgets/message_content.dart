import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:open_filex/open_filex.dart';

import '../../../../../core/utils/enums/message_type.dart';
import '../../../../../core/widgets/media_viewer/linkifed_text.dart';
import '../../../../../core/widgets/media_viewer/media_viewer_page.dart';
import '../../../domain/entity/message_entity.dart';
import '../../../domain/entity/message_media_entity.dart';
import '../../../domain/entity/message_metadata_entity.dart';
import 'audio_message_content.dart';
import 'message_metadata_row.dart';

class MessageContent extends StatelessWidget {
  final MessageEntity message;
  final Color textColor;
  final String currentUserId;
  final bool isMine;

  const MessageContent({
    super.key,
    required this.message,
    required this.textColor,
    required this.currentUserId,
    required this.isMine,
  });

  @override
  Widget build(BuildContext context) {
    if (message.isDeleted) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Text(
          '🚫 This message was deleted',
          style: TextStyle(
            color: textColor.withOpacity(0.6),
            fontSize: 14,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    return switch (message.type) {
      MessageType.audio => AudioMessageContent(
        message: message,
        activeColor: textColor,
        isMine: isMine,
        currentUserId: currentUserId,
      ),
      MessageType.media => _MediaContent(
        message: message,
        textColor: textColor,
        isMine: isMine,
        currentUserId: currentUserId,
      ),
      MessageType.file => _FileContent(
        message: message,
        textColor: textColor,
        isMine: isMine,
        currentUserId: currentUserId,
      ),
      _ => _TextContent(
        message: message,
        textColor: textColor,
        isMine: isMine,
        currentUserId: currentUserId,
      ),
    };
  }
}

// ── Meta row ──────────────────────────────────────────────────────────────────

class _MetaRow extends StatelessWidget {
  final MessageEntity message;
  final String currentUserId;
  final bool isMine;

  const _MetaRow({
    required this.message,
    required this.currentUserId,
    required this.isMine,
  });

  @override
  Widget build(BuildContext context) => MessageMetadataRow(
    message: message,
    isMine: isMine,
    currentUserId: currentUserId,
  );
}

// ── Text (with link detection) ────────────────────────────────────────────────

class _TextContent extends StatelessWidget {
  final MessageEntity message;
  final Color textColor;
  final bool isMine;
  final String currentUserId;

  const _TextContent({
    required this.message,
    required this.textColor,
    required this.isMine,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        LinkifiedText(
          message.content,
          style: TextStyle(color: textColor, fontSize: 15),
          linkStyle: TextStyle(
            color: isMine
                ? Colors.white
                : Theme.of(context).colorScheme.primary,
            fontSize: 15,
            decoration: TextDecoration.underline,
            decorationColor: isMine
                ? Colors.white
                : Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        _MetaRow(
          message: message,
          currentUserId: currentUserId,
          isMine: isMine,
        ),
      ],
    );
  }
}

// ── Media (images + videos album) ────────────────────────────────────────────

class _MediaContent extends StatelessWidget {
  final MessageEntity message;
  final Color textColor;
  final bool isMine;
  final String currentUserId;

  const _MediaContent({
    required this.message,
    required this.textColor,
    required this.isMine,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _MediaGrid(items: message.mediaItems),
        Padding(
          padding: EdgeInsets.fromLTRB(10, message.hasCaption ? 6 : 4, 10, 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (message.hasCaption) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: LinkifiedText(
                    message.content,
                    style: TextStyle(color: textColor, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 4),
              ],
              _MetaRow(
                message: message,
                currentUserId: currentUserId,
                isMine: isMine,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Media grid ────────────────────────────────────────────────────────────────

class _MediaGrid extends StatelessWidget {
  final List<MessageMediaEntity> items;

  const _MediaGrid({required this.items});

  void _open(BuildContext context, int index) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        pageBuilder: (_, __, ___) =>
            MediaViewerPage(items: items, initialIndex: index),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    if (items.length == 1) {
      return GestureDetector(
        onTap: () => _open(context, 0),
        child: _MediaTile(item: items.first),
      );
    }

    if (items.length == 2) {
      return Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _open(context, 0),
              child: _MediaTile(item: items[0], aspectRatio: 1),
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: GestureDetector(
              onTap: () => _open(context, 1),
              child: _MediaTile(item: items[1], aspectRatio: 1),
            ),
          ),
        ],
      );
    }

    if (items.length == 3) {
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => _open(context, 0),
              child: _MediaTile(item: items[0], aspectRatio: 0.85),
            ),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _open(context, 1),
                  child: _MediaTile(item: items[1], aspectRatio: 1),
                ),
                const SizedBox(height: 2),
                GestureDetector(
                  onTap: () => _open(context, 2),
                  child: _MediaTile(item: items[2], aspectRatio: 1),
                ),
              ],
            ),
          ),
        ],
      );
    }

    // 4+ items — 2×2 grid
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemCount: items.length > 4 ? 4 : items.length,
      itemBuilder: (context, index) {
        final isOverflowTile = index == 3 && items.length > 4;
        return GestureDetector(
          onTap: () => _open(context, index),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _MediaTile(item: items[index]),
              if (isOverflowTile)
                Container(
                  color: Colors.black54,
                  child: Center(
                    child: Text(
                      '+${items.length - 4}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _MediaTile extends StatelessWidget {
  final MessageMediaEntity item;
  final double? aspectRatio;

  const _MediaTile({required this.item, this.aspectRatio});

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    // Always prefer local file — available offline, zero network cost
    if (item.localPath != null) {
      imageWidget = Image.file(
        File(item.localPath!),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _errorWidget(),
      );
    } else {
      // CachedNetworkImage — serves from disk cache when offline
      imageWidget = CachedNetworkImage(
        imageUrl: item.url,
        fit: BoxFit.cover,
        placeholder: (_, __) => _placeholder(context),
        errorWidget: (_, __, ___) => _offlineWidget(),
      );
    }

    Widget tile = Hero(
      tag: 'media_${item.id}',
      child: aspectRatio != null
          ? AspectRatio(aspectRatio: aspectRatio!, child: imageWidget)
          : imageWidget,
    );

    if (item.isVideo) {
      tile = Stack(
        fit: StackFit.passthrough,
        children: [
          tile,
          const Positioned.fill(
            child: Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black38,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return tile;
  }

  Widget _placeholder(BuildContext context) => AspectRatio(
    aspectRatio: aspectRatio ?? 1,
    child: Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    ),
  );

  Widget _errorWidget() => AspectRatio(
    aspectRatio: aspectRatio ?? 1,
    child: Container(
      color: Colors.grey.shade300,
      child: const Center(child: Icon(Icons.broken_image_rounded, size: 26)),
    ),
  );

  // Shown when the image is not in the cache and the device is offline
  Widget _offlineWidget() => AspectRatio(
    aspectRatio: aspectRatio ?? 1,
    child: Container(
      color: Colors.grey.shade800,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, color: Colors.white54, size: 22),
            SizedBox(height: 4),
            Text(
              'Offline',
              style: TextStyle(color: Colors.white54, fontSize: 11),
            ),
          ],
        ),
      ),
    ),
  );
}

// ── File / Document ───────────────────────────────────────────────────────────
// Replace the existing _FileContent class in message_content.dart with this.

class _FileContent extends StatefulWidget {
  final MessageEntity message;
  final Color textColor;
  final bool isMine;
  final String currentUserId;

  const _FileContent({
    required this.message,
    required this.textColor,
    required this.isMine,
    required this.currentUserId,
  });

  @override
  State<_FileContent> createState() => _FileContentState();
}

class _FileContentState extends State<_FileContent> {
  bool _isDownloading = false;
  bool _isOpening = false;

  /// null = check in progress, true = available locally, false = needs download
  bool? _isLocallyAvailable;

  /// Notifies all _FileContent instances to re-check availability after any
  /// file is downloaded. This handles the case where identical PDFs (same
  /// name+size) should all update their badge when one is downloaded.
  static final ValueNotifier<int> _cacheNotifier = ValueNotifier<int>(0);

  static IconData _iconFor(String name) {
    final ext = name.split('.').last.toLowerCase();
    return switch (ext) {
      'pdf' => Icons.picture_as_pdf_rounded,
      'doc' || 'docx' => Icons.description_rounded,
      'xls' || 'xlsx' => Icons.table_chart_rounded,
      'ppt' || 'pptx' => Icons.slideshow_rounded,
      'zip' => Icons.folder_zip_rounded,
      _ => Icons.insert_drive_file_rounded,
    };
  }

  static Color _colorFor(String name) {
    final ext = name.split('.').last.toLowerCase();
    return switch (ext) {
      'pdf' => const Color(0xFFFF6B6B),
      'doc' || 'docx' => const Color(0xFF339AF0),
      'xls' || 'xlsx' => const Color(0xFF51CF66),
      'ppt' || 'pptx' => const Color(0xFFFF922B),
      'zip' => const Color(0xFF845EF7),
      _ => const Color(0xFF868E96),
    };
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1048576) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / 1048576).toStringAsFixed(1)} MB';
  }

  bool _isLocalPath(String path) =>
      path.startsWith('/') ||
      path.startsWith('file://') ||
      path.startsWith('content://');

  /// A stable cache key derived from file metadata (name + size).
  /// Identical files (same name & size) share a cache entry.
  String _stableCacheKey(FileMetadata meta) =>
      'sawa_file_${meta.fileName}_${meta.fileSize}';

  @override
  void initState() {
    super.initState();
    // Perform synchronous checks BEFORE the first build to avoid badge flicker.
    // Only fall through to the async cache check if no sync path resolves.
    _isLocallyAvailable = _syncCheckAvailability();
    if (_isLocallyAvailable == null) {
      _checkCacheAvailability();
    }
    _cacheNotifier.addListener(_onCacheChanged);
  }

  /// Synchronous availability check — runs before the first build.
  /// Returns true/false if it can determine availability, null if async
  /// cache check is needed.
  bool? _syncCheckAvailability() {
    if (widget.message.isOptimistic) return true;

    final meta = widget.message.metadata;
    if (meta is! FileMetadata) return null;
    final content = widget.message.content;

    // 1. Sender-side local path
    if (meta.localFilePath != null && File(meta.localFilePath!).existsSync()) {
      return true;
    }

    // 2. Content is a local path
    if (_isLocalPath(content) && File(content).existsSync()) {
      return true;
    }

    // Can't determine synchronously — need async cache check
    return null;
  }

  @override
  void dispose() {
    _cacheNotifier.removeListener(_onCacheChanged);
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant _FileContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.message.id != widget.message.id ||
        oldWidget.message.content != widget.message.content) {
      _isLocallyAvailable = _syncCheckAvailability();
      if (_isLocallyAvailable == null) {
        _checkCacheAvailability();
      }
    }
  }

  /// Called when any _FileContent instance downloads a file.
  void _onCacheChanged() {
    if (_isLocallyAvailable != true) {
      _checkCacheAvailability();
    }
  }

  /// Async cache check — only used when sync checks can't determine availability.
  Future<void> _checkCacheAvailability() async {
    final meta = widget.message.metadata;
    if (meta is! FileMetadata) return;
    try {
      final cacheKey = _stableCacheKey(meta);
      final cached = await DefaultCacheManager().getFileFromCache(cacheKey);
      if (mounted) setState(() => _isLocallyAvailable = cached != null);
    } catch (_) {
      if (mounted) setState(() => _isLocallyAvailable = false);
    }
  }

  Future<void> _openFile() async {
    final meta = widget.message.metadata as FileMetadata;
    final content = widget.message.content;

    // Still uploading
    if (widget.message.isOptimistic) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('File is still uploading…')));
      return;
    }

    // ── 1. Try localFilePath from metadata (sender-side, always offline) ──
    final localPath = meta.localFilePath;
    if (localPath != null && File(localPath).existsSync()) {
      setState(() => _isOpening = true);
      final result = await OpenFilex.open(localPath);
      if (mounted) setState(() => _isOpening = false);
      if (result.type != ResultType.done && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Cannot open ${meta.fileName}')));
      }
      return;
    }

    // ── 2. Fallback: content is still a local path ────────────────────────
    if (_isLocalPath(content) && File(content).existsSync()) {
      setState(() => _isOpening = true);
      final result = await OpenFilex.open(content);
      if (mounted) setState(() => _isOpening = false);
      if (result.type != ResultType.done && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Cannot open ${meta.fileName}')));
      }
      return;
    }

    // ── 3. Remote URL — cache-first, then download ────────────────────────
    try {
      final cacheManager = DefaultCacheManager();
      final cacheKey = _stableCacheKey(meta);

      // 3a. Check disk cache first — if cached, show "Opening…" not "Downloading…"
      FileInfo? cached = await cacheManager.getFileFromCache(cacheKey);

      if (cached != null) {
        if (!mounted) return;
        setState(() {
          _isOpening = true;
          _isLocallyAvailable = true;
        });
        final result = await OpenFilex.open(cached.file.path);
        if (mounted) setState(() => _isOpening = false);
        if (result.type != ResultType.done && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Cannot open ${meta.fileName}')),
          );
        }
        return;
      }

      // 3b. Not cached — download now (show "Downloading…")
      if (!mounted) return;
      setState(() => _isDownloading = true);

      final file = await cacheManager.getSingleFile(content, key: cacheKey);

      if (!mounted) return;
      setState(() {
        _isDownloading = false;
        _isOpening = true;
        _isLocallyAvailable = true;
      });

      // Notify other _FileContent instances with the same cache key to update
      _cacheNotifier.value++;

      final result = await OpenFilex.open(file.path);
      if (mounted) setState(() => _isOpening = false);
      if (result.type != ResultType.done && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Cannot open ${meta.fileName}')));
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isDownloading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'File not downloaded yet. Connect to internet to open it.',
          ),
        ),
      );
    }
  }

  /// Status text shown below the filename
  String _statusText(FileMetadata meta) {
    if (widget.message.isOptimistic) return 'Uploading…';
    if (_isDownloading) return 'Downloading…';
    if (_isOpening) return 'Opening…';
    if (_isLocallyAvailable == true) return _formatSize(meta.fileSize);
    if (_isLocallyAvailable == false) {
      return '${_formatSize(meta.fileSize)} · Tap to download';
    }
    // null = still checking — just show size (no flicker)
    return _formatSize(meta.fileSize);
  }

  @override
  Widget build(BuildContext context) {
    final meta = widget.message.metadata as FileMetadata;
    final color = _colorFor(meta.fileName);

    return GestureDetector(
      onTap: _isDownloading ? null : _openFile,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon — replaced with spinner while downloading
              Stack(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: _isDownloading
                        ? Padding(
                            padding: const EdgeInsets.all(10),
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: color,
                            ),
                          )
                        : Icon(_iconFor(meta.fileName), color: color, size: 22),
                  ),
                  // Download / downloaded badge — hidden during initial check
                  if (!_isDownloading &&
                      !widget.message.isOptimistic &&
                      _isLocallyAvailable != null)
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: _isLocallyAvailable == true
                              ? Colors.green
                              : Colors.grey,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: widget.isMine
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainerHighest,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          _isLocallyAvailable == true
                              ? Icons.check
                              : Icons.arrow_downward,
                          size: 10,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      meta.fileName,
                      style: TextStyle(
                        color: widget.textColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _statusText(meta),
                      style: TextStyle(
                        color: widget.textColor.withOpacity(0.55),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          MessageMetadataRow(
            message: widget.message,
            isMine: widget.isMine,
            currentUserId: widget.currentUserId,
          ),
        ],
      ),
    );
  }
}
