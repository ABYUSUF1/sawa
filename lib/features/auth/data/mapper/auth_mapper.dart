import '../../domain/entity/user_entity.dart';
import '../model/user_model.dart';
import '../model/user_obx.dart';

extension UserModelX on UserModel {
  UserEntity toEntity() => UserEntity(
    id: id,
    phoneNumber: phoneNumber,
    profileName: profileName,
    profileImage: profileImage,
    bio: bio,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isNewUser: isNewUser,
    lastSeenAt: lastSeenAt,
  );

  UserObx toObx() {
    return UserObx(
      serverId: id,
      phoneNumber: phoneNumber,
      profileName: profileName,
      profileImage: profileImage,
      bio: bio,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isNewUser: isNewUser,
      lastSeenAt: lastSeenAt,
    );
  }
}

extension UserEntityX on UserEntity {
  UserModel toModel() => UserModel(
    id: id,
    phoneNumber: phoneNumber,
    profileName: profileName,
    profileImage: profileImage,
    bio: bio,
    createdAt: createdAt,
    updatedAt: updatedAt,
    lastSeenAt: lastSeenAt,
  );

  // to obx
  UserObx toObx() => UserObx(
    serverId: id,
    phoneNumber: phoneNumber,
    profileName: profileName,
    bio: bio,
    profileImage: profileImage,
    lastSeenAt: lastSeenAt,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isNewUser: isNewUser,
  );
}

extension UserObxX on UserObx {
  UserEntity toEntity() => UserEntity(
    id: serverId,
    phoneNumber: phoneNumber,
    profileName: profileName,
    profileImage: profileImage,
    bio: bio,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isNewUser: isNewUser,
    lastSeenAt: lastSeenAt,
  );
}
