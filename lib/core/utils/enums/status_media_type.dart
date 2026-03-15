// coverage:ignore-file

enum StatusMediaType {
  image,
  video,
  text;

  static StatusMediaType fromString(String value) => switch (value) {
    'image' => image,
    'video' => video,
    _ => text,
  };

  String get value => name; // 'image' | 'video' | 'text'
}
