import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entity/message_entity.dart';

part 'conversation_state.freezed.dart';

@freezed
sealed class ConversationState with _$ConversationState {
  const factory ConversationState({
    @Default([]) List<MessageEntity> messages,

    // True only when there is zero cache — shows skeleton UI
    @Default(true) bool isLoading,

    // True when we have cache but are refreshing in background
    @Default(false) bool isRefreshing,

    @Default(false) bool isLoadingMore,
    @Default(true) bool hasMore,

    String? error,
    String? sendError,

    String? roomId,
    @Default(false) bool isRoomReady,
  }) = _ConversationState;
}
