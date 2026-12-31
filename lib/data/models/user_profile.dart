/// Represents a registered Weavora community member.
class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.preferredCraft,
    required this.registeredAt,
  });

  final String fullName;
  final String email;
  final String phone;
  final String role;
  final String preferredCraft;
  final DateTime registeredAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'role': role,
        'preferredCraft': preferredCraft,
        'registeredAt': registeredAt.toIso8601String(),
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      role: json['role'] as String? ?? 'Collector',
      preferredCraft: json['preferredCraft'] as String? ?? 'Handloom Sarees',
      registeredAt: DateTime.tryParse(json['registeredAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
