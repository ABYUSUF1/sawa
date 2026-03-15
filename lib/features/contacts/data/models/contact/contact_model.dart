import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_model.freezed.dart';
part 'contact_model.g.dart';

@freezed
sealed class ContactModel with _$ContactModel {
  const factory ContactModel({
    @JsonKey(includeIfNull: false) String? id,
    required String ownerUserId,
    required String contactUserId,
    required String contactName,
    required String contactPhone,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ContactModel;

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);
}
