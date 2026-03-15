import 'dart:io';
import 'package:file_picker/file_picker.dart';

class FilePickerService {
  /// Pick a single file with optional type filter.
  /// Returns null if cancelled or permission denied.
  Future<File?> pickSingleFile({
    FileType type = FileType.any,
    List<String>? allowedExtensions, // only used when type = FileType.custom
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: type,
      allowedExtensions: allowedExtensions,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return null;
    final path = result.files.single.path;
    return path == null ? null : File(path);
  }

  /// Pick multiple files with optional type filter.
  /// Returns empty list if cancelled or permission denied.
  Future<List<File>> pickMultipleFiles({
    FileType type = FileType.any,
    List<String>? allowedExtensions,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: type,
      allowedExtensions: allowedExtensions,
      allowMultiple: true,
    );
    if (result == null || result.files.isEmpty) return [];
    return result.files
        .where((f) => f.path != null)
        .map((f) => File(f.path!))
        .toList();
  }
}
