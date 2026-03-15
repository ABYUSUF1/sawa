import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod/legacy.dart';
import 'media_picker_state.dart';
import 'media_picker_service.dart';

final mediaPickerServiceProvider = Provider<MediaPickerService>(
  (_) => MediaPickerService(),
);

final mediaPickerNotifierProvider =
    StateNotifierProvider.autoDispose<MediaPickerNotifier, MediaPickerState>(
      (ref) => MediaPickerNotifier(ref.read(mediaPickerServiceProvider)),
    );

class MediaPickerNotifier extends StateNotifier<MediaPickerState> {
  final MediaPickerService _service;
  MediaPickerNotifier(this._service) : super(const MediaPickerState());

  Future<void> pickSingle(
    ImageSource source, {
    int? imageQuality,
    double? maxWidth,
    double? maxHeight,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final file = await _service.pickSingleImage(
        source: source,
        imageQuality: imageQuality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );
      if (file == null) {
        state = state.copyWith(isLoading: false);
        return;
      }
      state = state.copyWith(isLoading: false, pickedFiles: [file]);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> pickMultiple({
    int? imageQuality,
    double? maxWidth,
    double? maxHeight,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final files = await _service.pickMultipleImages(
        imageQuality: imageQuality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );
      state = state.copyWith(isLoading: false, pickedFiles: files);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clear() => state = const MediaPickerState();

  void removeAt(int index) {
    final updated = List<File>.from(state.pickedFiles)..removeAt(index);
    state = state.copyWith(pickedFiles: updated);
  }
}
