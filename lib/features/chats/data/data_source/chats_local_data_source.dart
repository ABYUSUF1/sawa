import 'package:flutter/foundation.dart';
import 'package:objectbox/objectbox.dart';
import '../../../../../core/services/local/objectbox/object_box_service.dart';
import '../../../../../core/services/local/objectbox/objectbox.g.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import '../mapper/chats_mapper.dart';
import '../models/chat_list_item_model/chat_list_item_model.dart';
import '../models/chat_list_item_model/chat_list_item_obx.dart';

class ChatRoomsLocalDataSource {
  final ObjectBoxService _objectBoxService;

  ChatRoomsLocalDataSource(this._objectBoxService);

  Box<ChatListItemObx> get _box => _objectBoxService.box<ChatListItemObx>();

  void saveChatListItem(ChatListItemModel model) {
    debugPrint(
      '🗄️  [LOCAL] saveChatListItem START '
      'room=${model.roomId} '
      'unread=${model.unreadCount} '
      'lastMsg="${model.lastMessageContent}"',
    );
    final obx = model.toObx();
    obx.obId = _findObxId(obx.uniqueKey) ?? 0;
    _box.put(obx);
    debugPrint(
      '🗄️  [LOCAL] saveChatListItem DONE room=${model.roomId} '
      'obId=${obx.obId}',
    );
  }

  void saveChatListItems(List<ChatListItemModel> models) {
    if (models.isEmpty) return;
    debugPrint('🗄️  [LOCAL] saveChatListItems: ${models.length} items');

    _objectBoxService.runInTransaction(() {
      final uniqueKeys = models.map((m) => '${m.userId}_${m.roomId}').toList();
      final existingQuery = _box
          .query(ChatListItemObx_.uniqueKey.oneOf(uniqueKeys))
          .build();
      final existingIdMap = {
        for (final e in existingQuery.find()) e.uniqueKey: e.obId,
      };
      existingQuery.close();

      final obxList = models.map((model) {
        final obx = model.toObx();
        obx.obId = existingIdMap[obx.uniqueKey] ?? 0;
        return obx;
      }).toList();

      _box.putMany(obxList);
    });
    debugPrint('🗄️  [LOCAL] saveChatListItems DONE');
  }

  List<ChatListItemEntity> getChatListItems(
    String userId, {
    bool includeArchived = false,
  }) {
    Condition<ChatListItemObx> condition = ChatListItemObx_.userId.equals(
      userId,
    );
    if (!includeArchived) {
      condition = condition & ChatListItemObx_.isArchived.equals(false);
    }
    final query = _box
        .query(condition)
        .order(ChatListItemObx_.isPinned, flags: Order.descending)
        .order(ChatListItemObx_.updatedAt, flags: Order.descending)
        .build();
    final results = query.find();
    query.close();
    debugPrint('🗄️  [LOCAL] getChatListItems: ${results.length} items');
    return results.map((obx) => obx.toEntity()).toList();
  }

  ChatListItemEntity? getChatListItem(String userId, String roomId) {
    final query = _box
        .query(ChatListItemObx_.uniqueKey.equals('${userId}_$roomId'))
        .build();
    final result = query.findFirst();
    query.close();
    return result?.toEntity();
  }

  Stream<List<ChatListItemEntity>> watchChatListItems(
    String userId, {
    bool includeArchived = false,
  }) {
    debugPrint(
      '🗄️  [LOCAL] watchChatListItems: setting up reactive query '
      'userId=$userId includeArchived=$includeArchived',
    );

    Condition<ChatListItemObx> condition = ChatListItemObx_.userId.equals(
      userId,
    );
    if (!includeArchived) {
      condition = condition & ChatListItemObx_.isArchived.equals(false);
    }

    return _box
        .query(condition)
        .order(ChatListItemObx_.isPinned, flags: Order.descending)
        .order(ChatListItemObx_.updatedAt, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) {
          final items = query.find().map((obx) => obx.toEntity()).toList();
          debugPrint('🗄️  [LOCAL] ObxWatch FIRED: ${items.length} items');
          return items;
        });
  }

  bool hasCachedChatList(String userId) {
    final query = _box.query(ChatListItemObx_.userId.equals(userId)).build();
    final count = query.count();
    query.close();
    return count > 0;
  }

  int getUnreadChatsCount(String userId) {
    final query = _box
        .query(
          ChatListItemObx_.userId.equals(userId) &
              ChatListItemObx_.unreadCount.greaterThan(0) &
              ChatListItemObx_.isArchived.equals(false),
        )
        .build();
    final count = query.count();
    query.close();
    return count;
  }

  void updatePinStatus(String userId, String roomId, bool isPinned) =>
      _updateField(userId, roomId, (e) => e.copyWith(isPinned: isPinned));

  void updateArchiveStatus(String userId, String roomId, bool isArchived) =>
      _updateField(userId, roomId, (e) => e.copyWith(isArchived: isArchived));

  void updateMuteStatus(String userId, String roomId, bool isMuted) =>
      _updateField(userId, roomId, (e) => e.copyWith(isMuted: isMuted));

  void deleteChatListItem(String userId, String roomId) {
    final id = _findObxId('${userId}_$roomId');
    if (id != null) _box.remove(id);
  }

  void clearChatList(String userId) {
    final query = _box.query(ChatListItemObx_.userId.equals(userId)).build();
    final ids = query.property(ChatListItemObx_.obId).find();
    query.close();
    if (ids.isNotEmpty) _box.removeMany(ids);
  }

  void _updateField(
    String userId,
    String roomId,
    ChatListItemEntity Function(ChatListItemEntity) transform,
  ) {
    final entity = getChatListItem(userId, roomId);
    if (entity == null) return;
    final updated = transform(entity).copyWith(updatedAt: DateTime.now());
    final obx = updated.toObx();
    obx.obId = _findObxId(obx.uniqueKey) ?? 0;
    _box.put(obx);
  }

  int? _findObxId(String uniqueKey) {
    final query = _box
        .query(ChatListItemObx_.uniqueKey.equals(uniqueKey))
        .build();
    final result = query.findFirst();
    query.close();
    return result?.obId;
  }
}
