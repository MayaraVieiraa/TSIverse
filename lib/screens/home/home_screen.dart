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


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      title: 'Descubra Conteúdos',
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
                    'Descubra Conteúdos',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Explore materiais criados por estudantes de TI',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (value) => articleController.setSearchQuery(value),
                decoration: InputDecoration(
                  hintText: 'Buscar por título, autor ou tecnologia...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Category Filter
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: ArticleCategory.values.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Obx(() {
                      final isSelected = articleController.selectedCategory.value == null;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          selected: isSelected,
                          label: const Text('Todas'),
                          onSelected: (_) => articleController.setSelectedCategory(null),
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      );
                    });
                  }
                  final category = ArticleCategory.values[index - 1];
                  return Obx(() {
                    final isSelected = articleController.selectedCategory.value == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text('${category.icon} ${category.label}'),
                        onSelected: (_) => articleController.setSelectedCategory(category),
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
            // Articles Grid
            Obx(() {
              final articles = articleController.filteredArticles;
              if (articles.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        const Icon(Icons.search_off, size: 48, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text('Nenhum artigo encontrado'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => articleController.setSearchQuery(''),
                          child: const Text('Limpar filtros'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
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
                ),
              );
            }),
            const SizedBox(height: 32),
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
