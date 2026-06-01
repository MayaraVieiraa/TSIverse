class Chapter {
  final String id;
  final String title;
  final String content;
  final int order;

  Chapter({
    required this.id,
    required this.title,
    required this.content,
    required this.order,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      order: json['order'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'order': order,
    };
  }

  Chapter copyWith({
    String? id,
    String? title,
    String? content,
    int? order,
  }) {
    return Chapter(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      order: order ?? this.order,
    );
  }
}
