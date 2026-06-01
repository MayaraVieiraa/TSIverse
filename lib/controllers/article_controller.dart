import 'dart:async';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../models/article_model.dart';
import '../models/author_model.dart';
import '../models/chapter_model.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class ArticleController extends GetxController {
  final FirestoreService _firestore = FirestoreService();
  final StorageService _storage = StorageService();

  final RxList<Article> articles = <Article>[].obs;
  final RxList<Article> filteredArticles = <Article>[].obs;
  final RxString searchQuery = ''.obs;
  final Rx<ArticleCategory?> selectedCategory = Rx(null);
  final RxSet<String> favorites = <String>{}.obs;
  final RxBool isLoading = false.obs;
  final RxBool isPublishing = false.obs;

  StreamSubscription<List<Article>>? _articlesSub;
  StreamSubscription<Set<String>>? _favoritesSub;

  @override
  void onInit() {
    super.onInit();
    _subscribeArticles();
    ever(searchQuery, (_) => _filterArticles());
    ever(selectedCategory, (_) => _filterArticles());
  }

  @override
  void onClose() {
    _articlesSub?.cancel();
    _favoritesSub?.cancel();
    super.onClose();
  }

  void _subscribeArticles() {
    isLoading.value = true;
    _articlesSub?.cancel();
    _articlesSub = _firestore.articlesStream().listen(
      (list) {
        articles.value = list;
        _filterArticles();
        isLoading.value = false;
      },
      onError: (_) => isLoading.value = false,
    );
  }

  void subscribeToFavorites(String userId) {
    _favoritesSub?.cancel();
    _favoritesSub = _firestore.favoritesStream(userId).listen((set) {
      favorites.assignAll(set);
    });
  }

  void unsubscribeFavorites() {
    _favoritesSub?.cancel();
    favorites.clear();
  }

  void _filterArticles() {
    final query = searchQuery.value.toLowerCase();
    final category = selectedCategory.value;
    filteredArticles.value = articles.where((a) {
      final matchSearch = query.isEmpty ||
          a.title.toLowerCase().contains(query) ||
          a.author.name.toLowerCase().contains(query) ||
          a.tags.any((t) => t.toLowerCase().contains(query)) ||
          a.description.toLowerCase().contains(query);
      final matchCategory = category == null || a.category == category;
      return matchSearch && matchCategory;
    }).toList();
  }

  void setSearchQuery(String query) => searchQuery.value = query;

  void setSelectedCategory(ArticleCategory? category) =>
      selectedCategory.value = category;

  Future<void> toggleFavorite(String articleId, String userId) async {
    if (favorites.contains(articleId)) {
      favorites.remove(articleId);
      await _firestore.removeFavorite(userId, articleId);
    } else {
      favorites.add(articleId);
      await _firestore.addFavorite(userId, articleId);
    }
  }

  bool isFavorite(String articleId) => favorites.contains(articleId);

  Article? getArticleById(String id) {
    try {
      return articles.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<Article?> fetchArticleById(String id) async {
    final local = getArticleById(id);
    if (local != null) return local;
    return _firestore.getArticleById(id);
  }

  List<Article> getFavoriteArticles() =>
      articles.where((a) => favorites.contains(a.id)).toList();

  List<Article> getArticlesByCategory(ArticleCategory category) =>
      articles.where((a) => a.category == category).toList();

  List<Article> getArticlesByAuthor(String authorId) =>
      articles.where((a) => a.author.id == authorId).toList();

  Future<void> incrementViews(String articleId) async {
    await _firestore.incrementViews(articleId);
  }

  Future<bool> publishArticle({
    required String title,
    required String description,
    required Author author,
    required ArticleCategory category,
    required List<String> tags,
    required List<Chapter> chapters,
    XFile? coverFile,
    String coverUrl = '',
  }) async {
    isPublishing.value = true;
    try {
      String finalCoverUrl = coverUrl;
      final tempId = DateTime.now().millisecondsSinceEpoch.toString();

      if (coverFile != null) {
        finalCoverUrl = await _storage.uploadCoverImage(coverFile, tempId);
      }

      await _firestore.createArticle(
        title: title,
        description: description,
        author: author,
        category: category,
        tags: tags,
        cover: finalCoverUrl,
        chapters: chapters,
      );
      return true;
    } catch (e) {
      Get.snackbar(
        'Erro',
        'Não foi possível publicar o artigo. Tente novamente. ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isPublishing.value = false;
    }
  }
}
