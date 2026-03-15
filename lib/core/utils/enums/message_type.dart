enum MessageType {
  text,
  audio,
  media, // all image/video sends — single or album
  file, // documents (pdf, doc, zip, etc.)
  sticker;

  static MessageType fromString(String value) => MessageType.values.firstWhere(
    (e) => e.name == value,
    orElse: () => MessageType.text,
  );
}
