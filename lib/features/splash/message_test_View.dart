import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/conversation/domain/entity/message_entity.dart';
import '../conversation/presentation/riverpod/conversation_provider.dart';

class MessageTestView extends ConsumerStatefulWidget {
  const MessageTestView({super.key});

  @override
  ConsumerState<MessageTestView> createState() => _MessageTestViewState();
}

class _MessageTestViewState extends ConsumerState<MessageTestView> {
  List<MessageEntity> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback if you want to ensure the widget is built
    // or just call it directly since it's a local data source.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMessages();
    });
  }

  Future<void> _loadMessages() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final local = ref.read(conversationLocalDataSourceProvider);

      // Replace with a valid roomId from your database to see results
      const testRoomId = 'b1fcacb0-5df7-4aec-b164-bf903c22fe20';

      final messages = local.getMessages(testRoomId, limit: 50);

      // Print all messages and their statuses to console for debugging
      debugPrint('--- Message Test Log: Room $testRoomId ---');
      if (messages.isEmpty) {
        debugPrint('No messages found for this room.');
      }

      for (final m in messages) {
        debugPrint('Message: id=${m.id}, content="${m.content}"');
        for (final status in m.messageStatus) {
          debugPrint(
            '  Status: user=${status.userId}, status=${status.status}, updatedAt=${status.updatedAt}',
          );
        }
      }

      setState(() {
        _messages = messages;
      });
    } catch (e) {
      debugPrint('Error loading messages: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Message Test'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadMessages),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _messages.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No messages found in ObjectBox.'),
                  const SizedBox(height: 16),
                  Text(
                    'Room ID: your-room-id-here',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadMessages,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final m = _messages[index];
                final statuses = m.messageStatus
                    .map(
                      (s) =>
                          '${s.userId.length > 4 ? s.userId.substring(0, 4) : s.userId}:${s.status.name}',
                    )
                    .join(', ');

                return ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      (m.senderId ?? '?').characters.take(1).toString(),
                    ),
                  ),
                  title: Text(m.content),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ID: ${m.id}'),
                      Text(
                        'Statuses: ${statuses.isEmpty ? "None" : statuses}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  trailing: Text(
                    '${m.createdAt.hour}:${m.createdAt.minute.toString().padLeft(2, "0")}',
                    style: const TextStyle(fontSize: 10),
                  ),
                );
              },
            ),
    );
  }
}
