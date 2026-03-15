import 'package:flutter_riverpod/legacy.dart';
import 'package:sawa/features/conversation/presentation/riverpod/notifier/conversation_input/conversation_input_notifier.dart';
import 'package:sawa/features/conversation/presentation/riverpod/notifier/conversation_input/conversation_input_state.dart';

import '../../../../../../core/riverpod/audio_provider.dart';

final conversationInputProvider =
    StateNotifierProvider.autoDispose<
      ConversationInputNotifier,
      ConversationInputState
    >(
      (ref) => ConversationInputNotifier(
        recorder: ref.read(audioRecorderServiceProvider),
      ),
    );
