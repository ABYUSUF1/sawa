import 'dart:io';

class FilePickerState {
  final bool isLoading;
  final List<File> pickedFiles;
  final String? error;

  const FilePickerState({
    this.isLoading = false,
    this.pickedFiles = const [],
    this.error,
  });

  FilePickerState copyWith({
    bool? isLoading,
    List<File>? pickedFiles,
    String? error,
  }) {
    return FilePickerState(
      isLoading: isLoading ?? this.isLoading,
      pickedFiles: pickedFiles ?? this.pickedFiles,
      error: error,
    );
  }
}
