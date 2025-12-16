class User {
  final String username;
  final String fullName;
  final String password;
  final String? profileImagePath;
  final DateTime dateOfBirth;

  User({
    required this.username,
    required this.fullName,
    required this.password,
    this.profileImagePath,
    required this.dateOfBirth,
  });

  User copyWith({
    String? username,
    String? fullName,
    String? password,
    String? profileImagePath,
    DateTime? dateOfBirth,
  }) {
    return User(
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      password: password ?? this.password,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }
}
