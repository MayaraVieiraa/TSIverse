import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../controllers/article_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../models/article_model.dart';
import '../../widgets/article_card.dart';
import '../../widgets/responsive_scaffold.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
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
    return ResponsiveScaffold(
      title: 'Explorar Áreas',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Explorar Áreas',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Descubra conteúdo por categoria',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            // Categories
            ...ArticleCategory.values.map((category) {
              final articles = articleController.getArticlesByCategory(category);
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          category.icon,
                          style: const TextStyle(fontSize: 32),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category.label,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${articles.length} artigos disponíveis',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (articles.isNotEmpty)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _getCrossAxisCount(context),
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return Obx(() {
                            final isFavorite = articleController.isFavorite(article.id);
                            return ArticleCard(
                              article: article,
                              isFavorite: isFavorite,
                              onTap: () => context.go('${AppRoutes.articleDetail}?id=${article.id}'),
                              onFavoriteTap: () => articleController.toggleFavorite(
                                article.id,
                                authController.currentUser.value?.id ?? '',
                              ),
                            );
                          });
                        },
                      )
                    else
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Text(
                            'Nenhum artigo nesta categoria',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return 2;
    if (width < 1000) return 3;
    return 4;
  }
}