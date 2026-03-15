import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/constants/supabase_tables.dart';
import '../../model/user_model.dart';

class AuthRemoteDatasource {
  final SupabaseClient _supabase;

  AuthRemoteDatasource(this._supabase);

  User? get _currentUser => _supabase.auth.currentUser;
  SupabaseQueryBuilder get _usersTable => _supabase.from(SupabaseTables.users);

  /// Nullable userId
  String? get userId => _currentUser?.id;

  bool get isSignedIn =>
      _currentUser != null && _currentUser!.phoneConfirmedAt != null;

  /// Send OTP to the user's phone
  Future<void> signInWithPhoneNumber(String phoneNumber) async {
    await _supabase.auth.signInWithOtp(phone: phoneNumber);
  }

  /// Verify OTP and return authenticated Supabase user
  Future<String> verifyOtp(String otp, String phone) async {
    final response = await _supabase.auth.verifyOTP(
      phone: phone,
      token: otp,
      type: OtpType.sms,
    );
    return response.user!.id;
  }

  /// Sign out the current user
  Future<void> signOut() async => _supabase.auth.signOut();

  /// Get user by ID (or null if not found)
  Future<UserModel?> getUserById(String userId) async {
    final response = await _usersTable.select().eq('id', userId).maybeSingle();
    return response != null ? UserModel.fromJson(response) : null;
  }

  // Get user by phone number (or null if not found)
  Future<UserModel?> getUserByPhoneNumber(String phoneNumber) async {
    final response = await _usersTable
        .select()
        .eq('phone_number', phoneNumber)
        .maybeSingle();
    return response != null ? UserModel.fromJson(response) : null;
  }

  /// Create a new user in the database
  Future<void> createUser(UserModel user) async {
    await _usersTable.insert(user.toJson());
  }

  Future<UserModel> createOrGetUser(String userId) async {
    final user = await getUserById(userId);
    if (user != null) return user.copyWith(isNewUser: false);

    final newUser = UserModel(
      id: userId,
      phoneNumber: "+${_currentUser!.phone}",
      profileName: null,
      bio: null,
      profileImage: null,
      createdAt: DateTime.now().toUtc(),
      updatedAt: DateTime.now().toUtc(),
      lastSeenAt: DateTime.now().toUtc(),
      isNewUser: true,
    );

    await createUser(newUser);
    return newUser;
  }

  /// Update user profile info
  Future<UserModel> updateProfile(UserModel user) async {
    final updatedData = {
      "profile_name": user.profileName,
      'bio': user.bio,
      'profile_image': user.profileImage,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };

    final updated = await _usersTable
        .update(updatedData)
        .eq('id', user.id)
        .select()
        .single();

    return UserModel.fromJson(updated);
  }

  Future<void> updateLastSeen() async {
    final userId = _currentUser?.id;

    if (userId == null) return;

    await _usersTable
        .update({'last_seen_at': DateTime.now().toUtc().toIso8601String()})
        .eq('id', userId);
  }
}
