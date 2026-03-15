class ContactEntity {
  final String? id;
  final String ownerUserId;
  final String contactUserId;
  final String contactName;
  final String contactPhone;
  final DateTime createdAt;
  final DateTime updatedAt;

  ContactEntity({
    required this.id,
    required this.ownerUserId,
    required this.contactUserId,
    required this.contactName,
    required this.contactPhone,
    required this.createdAt,
    required this.updatedAt,
  });

  // Copy with
  ContactEntity copyWith({
    String? id,
    String? ownerUserId,
    String? contactUserId,
    String? contactName,
    String? contactPhone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ContactEntity(
      id: id ?? this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      contactUserId: contactUserId ?? this.contactUserId,
      contactName: contactName ?? this.contactName,
      contactPhone: contactPhone ?? this.contactPhone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
