import 'package:sawa/features/auth/data/data_source/local/auth_local_data_source.dart';
import 'package:sawa/features/auth/data/data_source/remote/auth_remote_datasource.dart';
import 'package:sawa/features/auth/data/mapper/auth_mapper.dart';
import 'package:sawa/features/auth/domain/entity/user_entity.dart';
import '../../domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDatasource _remote;
  final AuthLocalDataSource _local;

  AuthRepoImpl(this._remote, this._local);

  @override
  Future<void> signInWithPhoneNumber(String phoneNumber) async {
    // Just forward the call to remote (Supabase)
    await _remote.signInWithPhoneNumber(phoneNumber);
  }

  @override
  Future<UserEntity> verifyOtp(String otp, String phone) async {
    // 1. Verify OTP and get Supabase-authenticated user model
    final userId = await _remote.verifyOtp(otp, phone);

    // 2. Ensure user exists in DB (get or create)
    final userModel = await _remote.createOrGetUser(userId);

    // 3. Cache the signed-in user locally (so app works offline)
    _local.upsertUser(userModel.toObx());

    // 4. Return domain entity
    return userModel.toEntity();
  }

  @override
  Future<void> signOut() async {
    await _remote.signOut();
    if (_remote.userId != null) {
      _local.deleteUser(_remote.userId!);
    }
  }

  @override
  Future<UserEntity> updateProfile(UserEntity user) async {
    // Update remote profile first
    final updatedModel = await _remote.updateProfile(user.toModel());

    _local.upsertUser(updatedModel.toObx());

    // Return updated domain entity
    return updatedModel.toEntity();
  }

  @override
  Future<UserEntity?> getUserById({required String userId}) async {
    // 1) Try local
    final local = _local.getUserById(userId);
    if (local != null) {
      // return cached user immediately
      return local.toEntity();
    }

    // 2) Not in local → try remote
    try {
      final remote = await _remote.getUserById(userId);
      if (remote != null) {
        // save to cache
        _local.upsertUser(remote.toObx());
        return remote.toEntity();
      }
    } catch (_) {}

    // 3) nothing found
    return null;
  }

  @override
  Future<UserEntity?> getUserByPhone({required String phone}) async {
    // 1) Try local
    final local = _local.getUserByPhoneNumber(phone);
    if (local != null) {
      // return cached user immediately
      return local.toEntity();
    }

    // 2) Not in local → try remote
    try {
      final remote = await _remote.getUserByPhoneNumber(phone);
      if (remote != null) {
        // save to cache
        _local.upsertUser(remote.toObx());
        return remote.toEntity();
      }
    } catch (_) {}

    // 3) nothing found
    return null;
  }

  @override
  String? myUserId() {
    return _remote.userId;
  }

  @override
  bool isSignedIn() {
    // Keep this remote-based since Supabase manages session tokens
    return _remote.isSignedIn;
  }

  @override
  Future<void> updateLastSeen() async {
    await _remote.updateLastSeen();
    _local.updateLastSeen(_remote.userId!);
  }
}
