import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mime/mime.dart';
import 'package:sawa/core/riverpod/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'bucket_names.dart';

final supabaseStorageServiceProvider = Provider<StorageService>((ref) {
  final supabase = ref.read(supabaseProvider);
  return StorageService(supabase);
});

class StorageService {
  final SupabaseClient _supabase;
  const StorageService(this._supabase);

  // ── Status media ───────────────────────────────────────────────────────────

  /// Uploads a status photo or video to the [BucketNames.statusMedia] bucket.
  /// Returns a signed URL valid for 24 h (the status lifetime).
  /// Returns null if the upload fails.
  ///
  /// Path layout:  {userId}/{timestamp}.{ext}
  /// This keeps each user's files isolated and prevents name collisions.
  Future<String?> uploadStatusMedia({
    required String userId,
    required String localPath,
  }) async {
    try {
      final file = File(localPath);
      if (!await file.exists()) throw Exception('File not found: $localPath');

      final ext = localPath.split('.').last.toLowerCase();
      final mimeType = lookupMimeType(localPath) ?? 'application/octet-stream';
      final storagePath =
          '$userId/${DateTime.now().millisecondsSinceEpoch}.$ext';

      await _supabase.storage
          .from(BucketNames.statusMedia)
          .upload(
            storagePath,
            file,
            fileOptions: FileOptions(
              contentType: mimeType,
              upsert: false,
              // 24-hour cache — matches status expiry
              cacheControl: '${60 * 60 * 24}',
            ),
          );

      // Signed URL valid for 25 h — slightly longer than the status lifetime
      // so the URL doesn't expire before the status does.
      return await _supabase.storage
          .from(BucketNames.statusMedia)
          .createSignedUrl(storagePath, 60 * 60 * 25);
    } catch (e) {
      debugPrint('StorageService.uploadStatusMedia failed: $e');
      return null;
    }
  }

  // ── Voice notes ────────────────────────────────────────────────────────────

  Future<String?> uploadVoiceNote(String localFilePath) async {
    try {
      final file = File(localFilePath);
      if (!await file.exists()) throw Exception('File not found');

      final fileName = 'vn_${DateTime.now().millisecondsSinceEpoch}.m4a';
      final path = 'audio/$fileName';

      await _supabase.storage
          .from(BucketNames.voiceNotes)
          .upload(
            path,
            file,
            fileOptions: const FileOptions(
              contentType: 'audio/m4a',
              cacheControl: '3600',
            ),
          );

      return _supabase.storage.from(BucketNames.voiceNotes).getPublicUrl(path);
    } catch (e) {
      debugPrint('StorageService.uploadVoiceNote failed: $e');
      return null;
    }
  }

  // ── General media / files ──────────────────────────────────────────────────

  Future<String?> uploadMedia(String localPath, String mediaType) async {
    try {
      final file = File(localPath);
      final ext = localPath.split('.').last;
      final path = '$mediaType/${DateTime.now().millisecondsSinceEpoch}.$ext';

      await _supabase.storage
          .from(BucketNames.mediaBucket)
          .upload(
            path,
            file,
            fileOptions: FileOptions(
              contentType:
                  lookupMimeType(localPath) ?? 'application/octet-stream',
              upsert: false,
            ),
          );

      return await _supabase.storage
          .from(BucketNames.mediaBucket)
          .createSignedUrl(path, 60 * 60 * 24 * 365);
    } catch (e) {
      debugPrint('StorageService.uploadMedia failed: $e');
      return null;
    }
  }

  Future<String?> uploadFile(String localPath) async {
    try {
      final file = File(localPath);
      final ext = localPath.split('.').last;
      final path = 'files/${DateTime.now().millisecondsSinceEpoch}.$ext';

      await _supabase.storage
          .from(BucketNames.mediaBucket)
          .upload(
            path,
            file,
            fileOptions: FileOptions(
              contentType:
                  lookupMimeType(localPath) ?? 'application/octet-stream',
              upsert: false,
            ),
          );

      return await _supabase.storage
          .from(BucketNames.mediaBucket)
          .createSignedUrl(path, 60 * 60 * 24 * 365);
    } catch (e) {
      debugPrint('StorageService.uploadFile failed: $e');
      return null;
    }
  }

  // ── Profile images ─────────────────────────────────────────────────────────

  Future<String> uploadImage({
    required String userId,
    required String bucketName,
    required File file,
    String? customPath,
  }) async {
    final processedFile = await _processImage(file);
    final fileBytes = await processedFile.readAsBytes();
    final path = customPath ?? '$bucketName/$userId/avatar.jpg';

    await _supabase.storage
        .from(bucketName)
        .uploadBinary(
          path,
          fileBytes,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
        );

    return _supabase.storage.from(bucketName).getPublicUrl(path);
  }

  String getImageUrl(String userId, String bucketName, {String? customPath}) {
    final path = customPath ?? '$bucketName/$userId/avatar.jpg';
    return _supabase.storage.from(bucketName).getPublicUrl(path);
  }

  Future<void> deleteImage(
    String userId,
    String bucketName, {
    String? customPath,
  }) async {
    final path = customPath ?? '$bucketName/$userId/avatar.jpg';
    await _supabase.storage.from(bucketName).remove([path]);
  }

  Future<File> _processImage(File originalImage) async {
    // TODO: compress before upload
    return originalImage;
  }
}
