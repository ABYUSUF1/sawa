import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:riverpod/legacy.dart';

import '../../../../domain/entity/attachment_entity.dart';
import 'attachment_picker_state.dart';

// Re-use your existing core service providers here.
// e.g. import 'package:sawa/core/services/media_service.dart';
// For brevity the notifier calls the packages directly —
// swap to your service providers if preferred.

final attachmentPickerProvider =
    StateNotifierProvider.autoDispose<
      AttachmentPickerNotifier,
      AttachmentPickerState
    >((_) => AttachmentPickerNotifier());

class AttachmentPickerNotifier extends StateNotifier<AttachmentPickerState> {
  AttachmentPickerNotifier() : super(const AttachmentPickerState());

  final _imagePicker = ImagePicker();

  // ── Images ──────────────────────────────────────────────────────────────

  Future<void> pickImagesFromGallery() => _run(() async {
    final files = await _imagePicker.pickMultiImage(
      maxWidth: 1920,
      imageQuality: 85,
    );
    return files.map((f) => ImageAttachment(File(f.path))).toList();
  });

  Future<void> pickImageFromCamera() => _run(() async {
    final file = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      imageQuality: 85,
    );
    return file == null ? [] : [ImageAttachment(File(file.path))];
  });

  // ── Videos ──────────────────────────────────────────────────────────────

  Future<void> pickVideoFromGallery() => _run(() async {
    final file = await _imagePicker.pickVideo(source: ImageSource.gallery);
    return file == null ? [] : [VideoAttachment(File(file.path))];
  });

  Future<void> pickVideoFromCamera() => _run(() async {
    final file = await _imagePicker.pickVideo(source: ImageSource.camera);
    return file == null ? [] : [VideoAttachment(File(file.path))];
  });

  // ── Documents ────────────────────────────────────────────────────────────

  Future<void> pickDocuments() => _run(() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
        'doc',
        'docx',
        'xls',
        'xlsx',
        'ppt',
        'pptx',
        'txt',
        'zip',
      ],
      allowMultiple: true,
    );
    if (result == null) return [];
    return result.files
        .where((f) => f.path != null)
        .map(
          (f) => DocumentAttachment(
            File(f.path!),
            fileName: f.name,
            fileSize: f.size,
            mimeType: lookupMimeType(f.path!) ?? 'application/octet-stream',
          ),
        )
        .toList();
  });

  // ── Helpers ──────────────────────────────────────────────────────────────

  void removeAt(int index) {
    final updated = List<Attachment>.from(state.picked)..removeAt(index);
    state = state.copyWith(picked: updated);
  }

  // Clears everything
  void clear() => state = const AttachmentPickerState();

  // Clears only media (images + videos) — keeps any document attachments.
  // Called after a media message is sent so pending docs stay in the strip.
  void clearMediaOnly() {
    final docsOnly = state.picked.whereType<DocumentAttachment>().toList();
    state = state.copyWith(picked: docsOnly);
  }

  /// Handles loading flag, error catching, and APPENDS results so the user
  /// can pick images then add a document in the same session.
  Future<void> _run(Future<List<Attachment>> Function() pick) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final results = await pick();
      state = state.copyWith(
        isLoading: false,
        picked: [...state.picked, ...results],
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
