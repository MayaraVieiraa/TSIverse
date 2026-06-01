import 'author_model.dart';
import 'chapter_model.dart';

enum ArticleCategory {
  frontend('Frontend', '💻'),
  backend('Backend', '⚙️'),
  database('Banco de Dados', '🗄️'),
  mobile('Mobile', '📱'),
  ai('IA', '🤖');

  final String label;
  final String icon;

  const ArticleCategory(this.label, this.icon);
}

class Article {
  final String id;
  final String title;
  final String description;
  final Author author;
  final ArticleCategory category;
  final List<String> tags;
  final String cover;
  final List<Chapter> chapters;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int views;
  final int favorites;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.author,
    required this.category,
    required this.tags,
    required this.cover,
    required this.chapters,
    required this.createdAt,
    required this.updatedAt,
    required this.views,
    required this.favorites,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      author: Author.fromJson(json['author'] as Map<String, dynamic>),
      category: ArticleCategory.values.firstWhere(
        (e) => e.label == json['category'],
        orElse: () => ArticleCategory.frontend,
      ),
      tags: List<String>.from(json['tags'] as List),
      cover: json['cover'] as String,
      chapters: (json['chapters'] as List)
          .map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      views: json['views'] as int,
      favorites: json['favorites'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'author': author.toJson(),
      'category': category.label,
      'tags': tags,
      'cover': cover,
      'chapters': chapters.map((e) => e.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'views': views,
      'favorites': favorites,
    };
  }

  Article copyWith({
    String? id,
    String? title,
    String? description,
    Author? author,
    ArticleCategory? category,
    List<String>? tags,
    String? cover,
    List<Chapter>? chapters,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? views,
    int? favorites,
  }) {
    return Article(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      author: author ?? this.author,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      cover: cover ?? this.cover,
      chapters: chapters ?? this.chapters,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      views: views ?? this.views,
      favorites: favorites ?? this.favorites,
    );
  }
}
