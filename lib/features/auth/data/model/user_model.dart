import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
sealed class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String phoneNumber,
    String? profileName,
    String? profileImage,
    String? bio,
    required DateTime lastSeenAt,
    required DateTime createdAt,
    DateTime? updatedAt,

    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool isNewUser,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
