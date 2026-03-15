import 'dart:io';

import 'package:sawa/core/constants/supabase_tables.dart';
import 'package:sawa/core/services/storage/bucket_names.dart';
import 'package:sawa/core/services/storage/storage_service.dart';
import 'package:sawa/features/auth/data/model/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileRemoteDataSource {
  final SupabaseClient _supabase;
  final StorageService _storageService;

  ProfileRemoteDataSource(this._supabase, this._storageService);

  String get userId => _supabase.auth.currentUser!.id;
  DateTime get updatedAt => DateTime.now().toUtc();

  // Upload Profile Image
  Future<UserModel> uploadProfileImage(File image) async {
    // Update image in storage first
    String imageUrl = await _storageService.uploadImage(
      userId: userId,
      bucketName: BucketNames.profileImages,
      file: image,
    );

    // then update image in database
    final result = await _supabase
        .from(SupabaseTables.users)
        .update({'profile_image': imageUrl, 'updated_at': updatedAt})
        .eq('id', userId)
        .select()
        .single();

    return UserModel.fromJson(result);
  }

  // Update Profile Name
  Future<UserModel> updateProfileName(String name) async {
    final result = await _supabase
        .from(SupabaseTables.users)
        .update({'profile_name': name, 'updated_at': updatedAt})
        .eq('id', userId)
        .select()
        .single();

    return UserModel.fromJson(result);
  }

  Future<UserModel> updateProfileBio(String bio) async {
    final result = await _supabase
        .from(SupabaseTables.users)
        .update({'bio': bio, 'updated_at': updatedAt})
        .eq('id', userId)
        .select()
        .single();

    return UserModel.fromJson(result);
  }
}
