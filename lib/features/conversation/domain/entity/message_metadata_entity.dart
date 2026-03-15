// domain/entity/message_metadata_entity.dart
//
// Caption is no longer stored in metadata.
// For media messages (type = media), caption lives in messages.content.
// For text messages, messages.content is the text itself.
// metadata is purely technical information the UI needs to render the bubble.

sealed class MessageMetadata {
  Map<String, dynamic> toMap();

  static MessageMetadata fromMap(String type, Map<String, dynamic> map) {
    return switch (type) {
      'audio' => AudioMetadata.fromMap(map),
      'file' => FileMetadata.fromMap(map),
      _ => EmptyMetadata(),
    };
  }
}

// ── Text / Media / Legacy image / video ───────────────────────────────────────
// No metadata needed — everything is either in content or message_media rows.

class EmptyMetadata extends MessageMetadata {
  @override
  Map<String, dynamic> toMap() => {};
}

// ── Audio ─────────────────────────────────────────────────────────────────────

class AudioMetadata extends MessageMetadata {
  final List<double> waveform;
  final int durationMs;
  final String? localPath; // used for immediate sender-side playback

  AudioMetadata({
    required this.waveform,
    required this.durationMs,
    this.localPath,
  });

  @override
  Map<String, dynamic> toMap() => {
    'waveform': waveform,
    'durationMs': durationMs,
    if (localPath != null) 'localPath': localPath,
  };

  factory AudioMetadata.fromMap(Map<String, dynamic> map) => AudioMetadata(
    waveform: (map['waveform'] as List<dynamic>? ?? [])
        .map((e) => (e as num).toDouble())
        .toList(),
    durationMs: (map['durationMs'] as num?)?.toInt() ?? 0,
    localPath: map['localPath'] as String?,
  );
}

// ── File / Document ───────────────────────────────────────────────────────────
// content = remote URL (after upload)
// metadata carries the display info the bubble needs

class FileMetadata extends MessageMetadata {
  final String fileName;
  final int fileSize; // bytes
  final String mimeType;
  final String? localFilePath; // sender-side path for offline opening

  FileMetadata({
    required this.fileName,
    required this.fileSize,
    required this.mimeType,
    this.localFilePath,
  });

  @override
  Map<String, dynamic> toMap() => {
    'fileName': fileName,
    'fileSize': fileSize,
    'mimeType': mimeType,
    if (localFilePath != null) 'localFilePath': localFilePath,
  };

  factory FileMetadata.fromMap(Map<String, dynamic> map) => FileMetadata(
    fileName: map['fileName'] as String? ?? '',
    fileSize: (map['fileSize'] as num?)?.toInt() ?? 0,
    mimeType: map['mimeType'] as String? ?? 'application/octet-stream',
    localFilePath: map['localFilePath'] as String?,
  );
}
