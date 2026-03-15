import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_input_state.freezed.dart';

@freezed
sealed class ConversationInputState with _$ConversationInputState {
  const factory ConversationInputState({
    @Default('') String text,
    @Default(false) bool isSending,
    @Default(false) bool showEmojiPicker,
    @Default(false) bool isRecording,
  }) = _ConversationInputState;
}

extension ConversationInputStateExtension on ConversationInputState {
  bool get canSend => text.trim().isNotEmpty;
}
