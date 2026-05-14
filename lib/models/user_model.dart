class User {
  final int id;
  final String fullName;
  final String email;
  final String role;
  final String? token;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['user_id'] as int,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': id,
      'full_name': fullName,
      'email': email,
      'role': role,
      'token': token,
    };
  }
}
