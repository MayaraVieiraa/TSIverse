import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';
import '../../config/app_colors.dart';
import '../../controllers/article_controller.dart';
import '../../widgets/responsive_scaffold.dart';

class ReaderScreen extends StatefulWidget {
  final String articleId;
  final int chapter;

  const ReaderScreen({
    Key? key,
    required this.articleId,
    required this.chapter,
  }) : super(key: key);

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late ArticleController articleController;
  late int currentChapter;

  @override
  void initState() {
    super.initState();
    articleController = Get.find<ArticleController>();
    currentChapter = widget.chapter;
  }

  @override
  Widget build(BuildContext context) {
    final article = articleController.getArticleById(widget.articleId);

    if (article == null || article.chapters.isEmpty) {
      return ResponsiveScaffold(
        title: 'Leitor',
        body: const Center(child: Text('Artigo não encontrado')),
      );
    }

    if (currentChapter < 1 || currentChapter > article.chapters.length) {
      currentChapter = 1;
    }

    final chapter = article.chapters[currentChapter - 1];

    return ResponsiveScaffold(
      title: article.title,
      actions: [
        IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _showChaptersModal(context, article),
        ),
      ],
      body: Column(
        children: [
          // Chapter Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Capítulo $currentChapter de ${article.chapters.length}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Text(
                  chapter.title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: MarkdownBody(
                data: chapter.content,
                selectable: true,
                styleSheet: MarkdownStyleSheet(
                  h1: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  h2: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  h3: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  p: const TextStyle(fontSize: 16, height: 1.6),
                  code: TextStyle(
                    backgroundColor: Colors.grey[200],
                    fontFamily: 'monospace',
                  ),
                  codeblockDecoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  codeblockPadding: const EdgeInsets.all(12),
                ),
              ),
            ),
          ),
          // Navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: currentChapter > 1
                        ? () {
                            setState(() => currentChapter--);
                          }
                        : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: currentChapter < article.chapters.length
                        ? () {
                            setState(() => currentChapter++);
                          }
                        : null,
                    label: const Text('Próximo'),
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showChaptersModal(BuildContext context, dynamic article) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Capítulos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: article.chapters.length,
                itemBuilder: (context, index) {
                  final chapter = article.chapters[index];
                  final isSelected = currentChapter == chapter.order;
                  return ListTile(
                    selected: isSelected,
                    selectedTileColor: AppColors.primary.withOpacity(0.1),
                    leading: CircleAvatar(
                      backgroundColor: isSelected ? AppColors.primary : Colors.grey[300],
                      child: Text(
                        chapter.order.toString(),
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    title: Text(chapter.title),
                    subtitle: Text(
                      '${(chapter.content.length / 1000).ceil()} min de leitura',
                    ),
                    onTap: () {
                      setState(() => currentChapter = chapter.order);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}