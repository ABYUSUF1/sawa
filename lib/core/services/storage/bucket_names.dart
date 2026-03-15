abstract final class BucketNames {
  static const String profileImages = 'profile_images';
  static const String voiceNotes = 'voice_notes';
  static const String mediaBucket = 'message-media';

  /// Dedicated bucket for status photos and videos.
  /// Bucket settings: public = false, max file size = 50MB,
  /// allowed MIME types: image/*, video/*
  static const String statusMedia = 'status-media';
}
