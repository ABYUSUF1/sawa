import 'dart:io';

import 'package:sawa/features/auth/data/mapper/auth_mapper.dart';
import 'package:sawa/features/auth/domain/entity/user_entity.dart';
import 'package:sawa/features/profile/data/data_source/profile_remote_data_source.dart';

import '../../domain/repo/profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDataSource _remoteDataSource;

  ProfileRepoImpl(this._remoteDataSource);

  @override
  Future<UserEntity> updateProfileBio(String bio) async {
    final model = await _remoteDataSource.updateProfileBio(bio);
    return model.toEntity();
  }

  @override
  Future<UserEntity> updateProfileName(String name) async {
    final model = await _remoteDataSource.updateProfileName(name);
    return model.toEntity();
  }

  @override
  Future<UserEntity> uploadProfileImage(File image) async {
    final model = await _remoteDataSource.uploadProfileImage(image);
    return model.toEntity();
  }
}
