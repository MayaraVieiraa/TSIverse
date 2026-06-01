import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article_model.dart';
import '../models/author_model.dart';
import '../models/chapter_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _articles =>
      _db.collection('articles');

  // ─── Articles ────────────────────────────────────────────────────────────

  Stream<List<Article>> articlesStream() {
    return _articles
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(_docToArticle).toList());
  }

  Stream<List<Article>> articlesByAuthorStream(String authorId) {
    return _articles
        .where('authorId', isEqualTo: authorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(_docToArticle).toList());
  }

  Future<Article?> getArticleById(String id) async {
    final doc = await _articles.doc(id).get();
    if (!doc.exists) return null;
    return _docToArticle(doc);
  }

  Future<String> createArticle({
    required String title,
    required String description,
    required Author author,
    required ArticleCategory category,
    required List<String> tags,
    required String cover,
    required List<Chapter> chapters,
  }) async {
    final ref = _articles.doc();
    final now = FieldValue.serverTimestamp();
    await ref.set({
      'id': ref.id,
      'title': title,
      'description': description,
      'authorId': author.id,
      'author': author.toJson(),
      'category': category.name,
      'tags': tags,
      'cover': cover,
      'chapters': chapters.map((c) => c.toJson()).toList(),
      'createdAt': now,
      'updatedAt': now,
      'views': 0,
      'favorites': 0,
    });
    return ref.id;
  }

  Future<void> updateArticle(String id, Map<String, dynamic> data) async {
    await _articles.doc(id).update({...data, 'updatedAt': FieldValue.serverTimestamp()});
  }

  Future<void> deleteArticle(String id) async {
    await _articles.doc(id).delete();
  }

  Future<void> incrementViews(String articleId) async {
    await _articles.doc(articleId).update({
      'views': FieldValue.increment(1),
    });
  }

  // ─── Favorites ───────────────────────────────────────────────────────────

  CollectionReference<Map<String, dynamic>> _favoritesOf(String userId) =>
      _db.collection('users').doc(userId).collection('favorites');

  Stream<Set<String>> favoritesStream(String userId) {
    return _favoritesOf(userId)
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.id).toSet());
  }

  Future<void> addFavorite(String userId, String articleId) async {
    await _favoritesOf(userId).doc(articleId).set({
      'articleId': articleId,
      'savedAt': FieldValue.serverTimestamp(),
    });
    await _articles.doc(articleId).update({
      'favorites': FieldValue.increment(1),
    });
  }

  Future<void> removeFavorite(String userId, String articleId) async {
    await _favoritesOf(userId).doc(articleId).delete();
    await _articles.doc(articleId).update({
      'favorites': FieldValue.increment(-1),
    });
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────

  Article _docToArticle(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Article(
      id: doc.id,
      title: data['title'] as String,
      description: data['description'] as String,
      author: Author.fromJson(data['author'] as Map<String, dynamic>),
      category: ArticleCategory.values.firstWhere(
        (e) => e.name == data['category'],
        orElse: () => ArticleCategory.frontend,
      ),
      tags: List<String>.from(data['tags'] as List),
      cover: data['cover'] as String? ?? '',
      chapters: ((data['chapters'] as List?) ?? [])
          .map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      views: (data['views'] as num?)?.toInt() ?? 0,
      favorites: (data['favorites'] as num?)?.toInt() ?? 0,
    );
  }
}
