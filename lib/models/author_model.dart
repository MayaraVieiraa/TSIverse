class Author {
  final String id;
  final String name;
  final String avatar;
  final String bio;
  final int followers;

  Author({
    required this.id,
    required this.name,
    required this.avatar,
    required this.bio,
    required this.followers,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      bio: json['bio'] as String,
      followers: json['followers'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'bio': bio,
      'followers': followers,
    };
  }

  Author copyWith({
    String? id,
    String? name,
    String? avatar,
    String? bio,
    int? followers,
  }) {
    return Author(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      followers: followers ?? this.followers,
    );
  }
}
