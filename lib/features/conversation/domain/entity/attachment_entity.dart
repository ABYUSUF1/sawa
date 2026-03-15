// features/conversation/data/attachment/attachment.dart
import 'dart:io';

/// One picked item. Pattern-match on the subtype at the send site.
sealed class Attachment {
  final File file;
  const Attachment(this.file);
}

class ImageAttachment extends Attachment {
  const ImageAttachment(super.file);
}

class VideoAttachment extends Attachment {
  const VideoAttachment(super.file);
}

class DocumentAttachment extends Attachment {
  /// Original filename e.g. "report.pdf" — file paths on Android are UUIDs.
  final String fileName;
  final int fileSize;
  final String mimeType;

  const DocumentAttachment(
    super.file, {
    required this.fileName,
    required this.fileSize,
    required this.mimeType,
  });
}
