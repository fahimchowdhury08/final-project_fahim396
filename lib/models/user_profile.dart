class UserProfile {
  final String id;
  final String? fullName;
  final String? phone;
  final DateTime createdAt;

  UserProfile({
    required this.id,
    this.fullName,
    this.phone,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      fullName: json['full_name'],
      phone: json['phone'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'phone': phone,
    };
  }
}