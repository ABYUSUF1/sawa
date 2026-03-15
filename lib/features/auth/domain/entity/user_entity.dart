class UserEntity {
  final String id;
  final String phoneNumber;
  final String? profileName;
  final String? bio;
  final String? profileImage;
  final DateTime lastSeenAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  // user should navigate to some screens if he new like:
  // 1. onboarding
  // 2. completeYourProfile

  // We can know from server if he exist or not while fetching..
  final bool isNewUser;

  UserEntity({
    required this.id,
    required this.phoneNumber,
    required this.profileName,
    required this.bio,
    required this.profileImage,
    required this.lastSeenAt,
    required this.createdAt,
    required this.updatedAt,
    required this.isNewUser,
  });

  bool get isBioEmpty => bio?.trim().isEmpty ?? true;

  // Copy with
  UserEntity copyWith({
    String? phoneNumber,
    String? profileName,
    String? bio,
    String? profileImage,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isNewUser,
  }) {
    return UserEntity(
      id: id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileName: profileName ?? this.profileName,
      bio: bio ?? this.bio,
      profileImage: profileImage ?? this.profileImage,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isNewUser: isNewUser ?? this.isNewUser,
    );
  }
}
