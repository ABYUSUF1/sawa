import '../models/chat_list_item_model/chat_list_item_model.dart';

enum ChatListUpdateType { upsert, delete }

class ChatListUpdateModel {
  final ChatListUpdateType type;
  final ChatListItemModel? item;
  final String? roomId;

  const ChatListUpdateModel._({required this.type, this.item, this.roomId});

  factory ChatListUpdateModel.upsert(ChatListItemModel item) =>
      ChatListUpdateModel._(
        type: ChatListUpdateType.upsert,
        item: item,
        roomId: item.roomId,
      );

  factory ChatListUpdateModel.delete(String roomId) =>
      ChatListUpdateModel._(type: ChatListUpdateType.delete, roomId: roomId);
}
