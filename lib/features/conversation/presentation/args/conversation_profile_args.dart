import '../../../contacts/domain/entities/contact_list_item_entity.dart';

class ConversationProfileArgs {
  final ContactListItemEntity fullUserInfo;
  final String? chatRoomId;

  const ConversationProfileArgs({
    required this.fullUserInfo,
    required this.chatRoomId,
  });

  // Safe access for the display name
  String get name => fullUserInfo.contact?.contactName.isNotEmpty == true
      ? fullUserInfo.contact!.contactName
      : fullUserInfo.user?.profileName ?? "Unknown";

  // Safe access for phone number (using ? to avoid crashes)
  String? get phoneNumber =>
      fullUserInfo.user?.phoneNumber ?? fullUserInfo.contact?.contactPhone;

  // Optimized image existence check
  bool get hasProfileImage {
    final image = fullUserInfo.user?.profileImage;
    return image != null && image.trim().isNotEmpty;
  }

  // Returns null if the image isn't valid, simplifying UI code
  String? get profileImageUrl =>
      hasProfileImage ? fullUserInfo.user!.profileImage : null;
}
