import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/entity/attachment_entity.dart';
import '../../../riverpod/notifier/attachment/attachment_picker_notifier.dart';

/// Horizontal strip shown above the input bar when the user has picked
/// one or more attachments. Each tile has an ✕ button to remove it.
class AttachmentPreviewStrip extends ConsumerWidget {
  const AttachmentPreviewStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picked = ref.watch(attachmentPickerProvider.select((s) => s.picked));

    // Renders nothing when there are no attachments — no layout cost.
    if (picked.isEmpty) return const SizedBox.shrink();

    final notifier = ref.read(attachmentPickerProvider.notifier);
    final theme = Theme.of(context);

    return Container(
      height: 96,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        border: Border(top: BorderSide(color: theme.dividerColor, width: 0.5)),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: picked.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final attachment = picked[index];
          return _AttachmentTile(
            attachment: attachment,
            onRemove: () => notifier.removeAt(index),
          );
        },
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final Attachment attachment;
  final VoidCallback onRemove;

  const _AttachmentTile({required this.attachment, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ── Thumbnail / icon ─────────────────────────────────────────
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 72,
            height: 80,
            child: switch (attachment) {
              ImageAttachment(:final file) => _ImageThumb(file: file),
              VideoAttachment(:final file) => _VideoThumb(file: file),
              DocumentAttachment(:final fileName) => _DocThumb(
                fileName: fileName,
              ),
            },
          ),
        ),

        // ── Remove button ────────────────────────────────────────────
        Positioned(
          top: -6,
          right: -6,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: theme.colorScheme.error,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 12, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Thumbnail sub-widgets ──────────────────────────────────────────────────

class _ImageThumb extends StatelessWidget {
  final File file;
  const _ImageThumb({required this.file});

  @override
  Widget build(BuildContext context) {
    return Image.file(file, fit: BoxFit.cover);
  }
}

class _VideoThumb extends StatelessWidget {
  final File file;
  const _VideoThumb({required this.file});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // A real app would use video_thumbnail package to generate a frame.
    // Showing a styled placeholder until then.
    return ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.videocam_rounded,
          color: theme.colorScheme.onSurfaceVariant,
          size: 28,
        ),
      ),
    );
  }
}

class _DocThumb extends StatelessWidget {
  final String fileName;
  const _DocThumb({required this.fileName});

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

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(fileName);
    return ColoredBox(
      color: color.withValues(alpha: 0.10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(_iconFor(fileName), color: color, size: 28),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              fileName,
              style: TextStyle(
                fontSize: 9,
                color: color,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
