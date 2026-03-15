import 'package:sawa/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepo {
  Future<void> signInWithPhoneNumber(String phoneNumber);
  Future<UserEntity> verifyOtp(String otp, String phone);
  Future<void> signOut();
  Future<UserEntity> updateProfile(UserEntity user);
  Future<UserEntity?> getUserById({required String userId});
  Future<UserEntity?> getUserByPhone({required String phone});
  String? myUserId();
  bool isSignedIn();
  Future<void> updateLastSeen();
}
