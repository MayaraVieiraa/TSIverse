class User {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final String bio;
  final int followers;
  final int following;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.bio,
    required this.followers,
    required this.following,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatar: json['avatar'] as String,
      bio: json['bio'] as String,
      followers: json['followers'] as int,
      following: json['following'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'bio': bio,
      'followers': followers,
      'following': following,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    String? bio,
    int? followers,
    int? following,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      followers: followers ?? this.followers,
      following: following ?? this.following,
    );
  }
}
