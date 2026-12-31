/// Represents a registered Marketra user account.
///
/// Stores only the salted [passwordHash] and never holds plain-text passwords.
class UserAccount {
  const UserAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String email;
  final String passwordHash;
  final DateTime createdAt;
}
