class AuthResponse {
  final int userId;
  final String token;
  final String email;
  final String username;
  final String profileImageUrl;

  AuthResponse({
    required this.userId,
    required this.token,
    required this.email,
    required this.username,
    required this.profileImageUrl,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      userId: json["userId"],
      token: json["token"],
      email: json["email"],
      username: json["username"],
      profileImageUrl: json["profileImageUrl"] ?? json["imageURL"] ?? "",
    );
  }
}
