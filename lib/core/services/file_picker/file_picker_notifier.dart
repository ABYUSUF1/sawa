import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/legacy.dart';
import 'file_picker_service.dart';
import 'file_picker_state.dart';

final filePickerServiceProvider = Provider<FilePickerService>((ref) {
  return FilePickerService();
});

final filePickerNotifierProvider =
    StateNotifierProvider.autoDispose<FilePickerNotifier, FilePickerState>(
      (ref) => FilePickerNotifier(ref.read(filePickerServiceProvider)),
    );

class FilePickerNotifier extends StateNotifier<FilePickerState> {
  final FilePickerService _service;

  FilePickerNotifier(this._service) : super(const FilePickerState());

  /// Pick a single document/file
  Future<void> pickSingle({
    FileType type = FileType.any,
    List<String>? allowedExtensions,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final file = await _service.pickSingleFile(
        type: type,
        allowedExtensions: allowedExtensions,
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

  /// Pick multiple documents/files
  Future<void> pickMultiple({
    FileType type = FileType.any,
    List<String>? allowedExtensions,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final files = await _service.pickMultipleFiles(
        type: type,
        allowedExtensions: allowedExtensions,
      );
      state = state.copyWith(isLoading: false, pickedFiles: files);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clear() => state = const FilePickerState();

  void removeAt(int index) {
    final updated = List<File>.from(state.pickedFiles)..removeAt(index);
    state = state.copyWith(pickedFiles: updated);
  }
}
