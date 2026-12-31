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
}
