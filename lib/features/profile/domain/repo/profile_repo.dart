import 'dart:io';

import 'package:sawa/features/auth/domain/entity/user_entity.dart';

abstract class ProfileRepo {
  Future<UserEntity> uploadProfileImage(File image);
  Future<UserEntity> updateProfileName(String name);
  Future<UserEntity> updateProfileBio(String bio);
}
