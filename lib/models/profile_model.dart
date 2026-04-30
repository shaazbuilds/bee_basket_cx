class ProfileModel {
  final String id;
  final String? fullName;
  final String? phone;
  final String? avatarUrl;
  final DateTime createdAt;

  ProfileModel({
    required this.id,
    this.fullName,
    this.phone,
    this.avatarUrl,
    required this.createdAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  ProfileModel copyWith({String? fullName, String? phone, String? avatarUrl}) {
    return ProfileModel(
      id: id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt,
    );
  }
}
