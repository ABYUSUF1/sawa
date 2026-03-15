import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/riverpod/supabase_provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../args/conversation_args.dart';
import '../riverpod/conversation_provider.dart';
import '../widgets/conversation_widgets/conversation_app_bar.dart';
import '../widgets/conversation_widgets/input_widgets/conversation_input_field.dart';
import '../widgets/conversation_widgets/conversation_body.dart';
import '../widgets/conversation_widgets/empty_conversation_widget.dart';

class ConversationView extends ConsumerWidget {
  final ConversationArgs args;
  const ConversationView({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(conversationNotifierProvider(args));
    final currentUserId = ref.watch(supabaseProvider).auth.currentUser!.id;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      appBar: ConversationAppBar(args: args),
      body: SafeArea(
        child: Column(
          children: [
            if (state.error != null) _ErrorBanner(message: state.error!),

            if (state.isLoading)
              const _SkeletonMessages()
            else if (state.messages.isEmpty)
              const EmptyConversationWidget()
            else
              ConversationBody(
                args: args,
                currentUserId: currentUserId,
                messages: state.messages,
                isLoadingMore: state.isLoadingMore,
                hasMore: state.hasMore,
                isRefreshing: state.isRefreshing,
              ),

            if (state.sendError != null)
              _SendErrorBanner(
                message: state.sendError!,
                onDismiss: () => ref
                    .read(conversationNotifierProvider(args).notifier)
                    .clearSendError(),
              ),

            ConversationInputField(args: args),
          ],
        ),
      ),
    );
  }
}

// ── Private widgets ───────────────────────────────────────────────────────────

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: theme.colorScheme.errorContainer,
      child: Text(
        message,
        style: TextStyle(
          color: theme.colorScheme.onErrorContainer,
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _SendErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback onDismiss;
  const _SendErrorBanner({required this.message, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: theme.colorScheme.errorContainer.withAlpha(180),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 16,
            color: theme.colorScheme.error,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.onErrorContainer,
              ),
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: Icon(
              Icons.close,
              size: 16,
              color: theme.colorScheme.onErrorContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonMessages extends StatelessWidget {
  const _SkeletonMessages();

  @override
  Widget build(BuildContext context) {
    // Show fake messages so the layout feels stable
    return Expanded(
      child: Skeletonizer(
        child: ListView.builder(
          reverse: true,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          itemCount: 10,
          itemBuilder: (context, index) {
            final isMine = index % 3 == 0;
            return Align(
              alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                ),
                width: (index % 2 == 0 ? 180 : 240).toDouble(),
                height: 36,
              ),
            );
          },
        ),
      ),
    );
  }
}
