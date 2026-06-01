import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../controllers/article_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../widgets/article_card.dart';
import '../../widgets/responsive_scaffold.dart';

class ArticleDetailScreen extends StatefulWidget {
  final String articleId;

  const ArticleDetailScreen({
    Key? key,
    required this.articleId,
  }) : super(key: key);

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late ArticleController articleController;
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    articleController = Get.find<ArticleController>();
    authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    final article = articleController.getArticleById(widget.articleId);

    if (article == null) {
      return ResponsiveScaffold(
        title: 'Artigo não encontrado',
        body: const Center(child: Text('Artigo não encontrado')),
      );
    }

    return ResponsiveScaffold(
      title: 'Detalhes do Artigo',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.grey[300],
              child: CachedNetworkImage(
                imageUrl: article.cover,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.broken_image),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(article.category).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${article.category.icon} ${article.category.label}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _getCategoryColor(article.category),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Title
                  Text(
                    article.title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Description
                  Text(
                    article.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatColumn(
                        icon: Icons.visibility,
                        label: 'Visualizações',
                        value: article.views.toString(),
                      ),
                      _StatColumn(
                        icon: Icons.favorite,
                        label: 'Favoritos',
                        value: article.favorites.toString(),
                      ),
                      _StatColumn(
                        icon: Icons.book,
                        label: 'Capítulos',
                        value: article.chapters.length.toString(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Author Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                article.author.avatar,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  article.author.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  article.author.bio,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${article.author.followers} seguidores',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Seguindo autor')),
                              );
                            },
                            child: const Text('Seguir'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Tags
                  const Text(
                    'Tags',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: article.tags.map((tag) {
                      return Chip(
                        label: Text(tag),
                        onDeleted: null,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  // Metadata
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _MetadataItem(
                          label: 'Publicado',
                          value: '${article.createdAt.day}/${article.createdAt.month}/${article.createdAt.year}',
                        ),
                        _MetadataItem(
                          label: 'Atualizado',
                          value: '${article.updatedAt.day}/${article.updatedAt.month}/${article.updatedAt.year}',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Chapters Section
                  if (article.chapters.isNotEmpty) ...[
                    const Text(
                      'Capítulos',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...article.chapters.map((chapter) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Text(
                              chapter.order.toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(chapter.title),
                          subtitle: Text(
                            '${(chapter.content.length / 1000).ceil()} min de leitura',
                          ),
                          trailing: const Icon(Icons.arrow_forward),
                          onTap: () => context.go(
                            '${AppRoutes.reader}?id=${widget.articleId}&chapter=${chapter.order}',
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                  const SizedBox(height: 24),
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: article.chapters.isNotEmpty
                              ? () => context.go(
                                    '${AppRoutes.reader}?id=${widget.articleId}&chapter=1',
                                  )
                              : null,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Começar a Ler'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() {
                          final isFavorite = articleController.isFavorite(widget.articleId);
                          return OutlinedButton(
                            onPressed: () => articleController.toggleFavorite(
                              widget.articleId,
                              authController.currentUser.value?.id ?? '',
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.red : null,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(dynamic category) {
    switch (category.toString()) {
      case 'ArticleCategory.frontend':
        return AppColors.frontendColor;
      case 'ArticleCategory.backend':
        return AppColors.backendColor;
      case 'ArticleCategory.database':
        return AppColors.databaseColor;
      case 'ArticleCategory.mobile':
        return AppColors.mobileColor;
      case 'ArticleCategory.ai':
        return AppColors.aiColor;
      default:
        return AppColors.primary;
    }
  }
}

class _StatColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatColumn({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
      ],
    );
  }
}

class _MetadataItem extends StatelessWidget {
  final String label;
  final String value;

  const _MetadataItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}