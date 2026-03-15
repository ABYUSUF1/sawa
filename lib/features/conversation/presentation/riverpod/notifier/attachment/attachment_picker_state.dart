import '../../../../domain/entity/attachment_entity.dart';

class AttachmentPickerState {
  final bool isLoading;
  final List<Attachment> picked;
  final String? error;

  const AttachmentPickerState({
    this.isLoading = false,
    this.picked = const [],
    this.error,
  });

  bool get hasAttachments => picked.isNotEmpty;

  AttachmentPickerState copyWith({
    bool? isLoading,
    List<Attachment>? picked,
    String? error,
  }) {
    return AttachmentPickerState(
      isLoading: isLoading ?? this.isLoading,
      picked: picked ?? this.picked,
      error: error,
    );
  }
}
