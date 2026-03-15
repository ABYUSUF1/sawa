import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/features/chats/presentation/riverpod/direct_room_provider.dart';
import 'package:sawa/features/contacts/domain/entities/contact_list_item_entity.dart';
import 'package:sawa/features/conversation/presentation/args/conversation_args.dart';
import '../../../../../core/riverpod/auth/global_auth_provider.dart';
import '../../riverpod/app_contacts_providers.dart';
import '../../riverpod/notifiers/app_contacts_notifier/app_contacts_state.dart';

class ContactListItem extends ConsumerWidget {
  final ContactListItemEntity appContact;
  final bool selectable;
  final bool navigateOnTap;

  const ContactListItem({
    super.key,
    required this.appContact,
    this.selectable = false,
    this.navigateOnTap = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appContactsNotifierProvider);
    final notifier = ref.read(appContactsNotifierProvider.notifier);

    final isSelectionMode =
        state is AppContactsSuccess && state.isSelectionMode;
    final isSelected =
        state is AppContactsSuccess &&
        state.selectedContacts.contains(appContact);

    final myCurrentId = ref.read(globalAuthProvider).value!.id;
    final bool isMyContact = appContact.user?.id == myCurrentId;

    final theme = Theme.of(context);

    return Container(
      color: isSelected
          ? theme.colorScheme.primary.withValues(alpha: .08)
          : null,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey[300],
          child: Text(
            appContact.contactName.isNotEmpty
                ? appContact.contactName[0].toUpperCase()
                : '?',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        title: Text(appContact.contactName + (isMyContact ? ' (You)' : '')),
        subtitle: appContact.isAppUser
            ? (appContact.user == null || appContact.user!.isBioEmpty
                  ? null
                  : Text(appContact.user!.bio ?? ''))
            : Text(appContact.contactPhone),
        trailing: selectable
            ? Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  color: isSelected ? theme.colorScheme.primary : null,
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              )
            : (appContact.isAppUser
                  ? null
                  : Text(
                      "Invite",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary,
                      ),
                    )),
        // Tap logic depends on selectable flag:
        onTap: () async {
          if (selectable) {
            // If already in selection mode, toggle. Otherwise, start selection mode
            if (isSelectionMode) {
              notifier.toggleContactSelection(appContact);
            } else {
              // start selection mode and select this appContact
              notifier.enterSelectionMode(appContact);
            }
            return;
          } else if (navigateOnTap) {
            // Get the room id if exist
            final chatListItem = ref
                .read(directRoomProvider(appContact.user!.id))
                .value;
            if (!context.mounted) return;

            context.pushNamed(
              AppRouteNames.conversation,
              extra: ConversationArgs(
                roomId: chatListItem?.roomId, // Null mean new chat
                otherUserId: appContact.user!.id,
                chatName: appContact.contactName,
                chatAvatarUrl: appContact.user?.profileImage,
                unreadCount: chatListItem?.unreadCount,
              ),
            );
          } else {
            // Invite flow or do nothing depending on your app
          }
        },

        // Long press: only used to begin selection when selectable true.
        onLongPress: selectable
            ? () {
                if (!isSelectionMode) {
                  notifier.enterSelectionMode(appContact);
                } else {
                  notifier.toggleContactSelection(appContact);
                }
              }
            : null,
      ),
    );
  }
}
