class User {
  final String name;
  final String email;
  final String avatarUrl;
  final String memberType;

  User({
    required this.name,
    required this.email,
    required this.avatarUrl,
    this.memberType = "Gold Member",
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
      avatarUrl: json['avatar_url'],
      memberType: json['member_type'] ?? "Thành viên mới",
    );
  }
}