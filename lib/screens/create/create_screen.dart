import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/app_colors.dart';
import '../../controllers/article_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../models/article_model.dart';
import '../../models/author_model.dart';
import '../../models/chapter_model.dart';
import '../../widgets/responsive_scaffold.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({Key? key}) : super(key: key);

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _tagsController = TextEditingController();
  final _coverUrlController = TextEditingController();
  final _chapterTitleController = TextEditingController();
  final _chapterContentController = TextEditingController();

  ArticleCategory? _selectedCategory;
  final List<Chapter> _chapters = [];
  XFile? _pickedCoverFile;
  String? _pickedCoverName;
  final ImagePicker _picker = ImagePicker();

  late final ArticleController _articleController;
  late final AuthController _authController;

  @override
  void initState() {
    super.initState();
    _articleController = Get.find<ArticleController>();
    _authController = Get.find<AuthController>();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    _coverUrlController.dispose();
    _chapterTitleController.dispose();
    _chapterContentController.dispose();
    super.dispose();
  }

  void _addChapter() {
    if (_chapterTitleController.text.trim().isEmpty ||
        _chapterContentController.text.trim().isEmpty) return;
    setState(() {
      _chapters.add(Chapter(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _chapterTitleController.text.trim(),
        content: _chapterContentController.text.trim(),
        order: _chapters.length + 1,
      ));
      _chapterTitleController.clear();
      _chapterContentController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Capítulo adicionado')),
    );
  }

  Future<void> _pickCoverImage() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1280,
      maxHeight: 720,
      imageQuality: 85,
    );
    if (file != null) {
      setState(() {
        _pickedCoverFile = file;
        _pickedCoverName = file.name;
        _coverUrlController.clear();
      });
    }
  }

  Future<void> _publish() async {
    if (_titleController.text.trim().isEmpty ||
        _descriptionController.text.trim().isEmpty ||
        _selectedCategory == null ||
        _chapters.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha título, descrição, categoria e ao menos um capítulo.')),
      );
      return;
    }

    final user = _authController.currentUser.value;
    if (user == null) return;

    final author = Author(
      id: user.id,
      name: user.name,
      avatar: user.avatar,
      bio: user.bio,
      followers: user.followers,
    );

    final tags = _tagsController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    final success = await _articleController.publishArticle(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      author: author,
      category: _selectedCategory!,
      tags: tags,
      chapters: List.from(_chapters),
      coverFile: _pickedCoverFile,
      coverUrl: _coverUrlController.text.trim(),
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Artigo publicado com sucesso!')),
      );
      _titleController.clear();
      _descriptionController.clear();
      _tagsController.clear();
      _coverUrlController.clear();
      setState(() {
        _selectedCategory = null;
        _chapters.clear();
        _pickedCoverFile = null;
        _pickedCoverName = null;
      });
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Criar Artigo',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Criar Novo Artigo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              _label('Título do Artigo'),
              const SizedBox(height: 8),
              TextField(
                controller: _titleController,
                decoration: _dec('Digite o título do seu artigo'),
              ),
              const SizedBox(height: 16),
              _label('Descrição'),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: _dec('Descreva o conteúdo do seu artigo'),
              ),
              const SizedBox(height: 16),
              _label('Categoria'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ArticleCategory.values.map((cat) {
                  final selected = _selectedCategory == cat;
                  return FilterChip(
                    selected: selected,
                    label: Text('${cat.icon} ${cat.label}'),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              _label('Tags (separadas por vírgula)'),
              const SizedBox(height: 8),
              TextField(
                controller: _tagsController,
                decoration: _dec('React, JavaScript, Frontend'),
              ),
              const SizedBox(height: 16),
              _label('Imagem de Capa'),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _coverUrlController,
                      enabled: _pickedCoverFile == null,
                      decoration: _dec('Cole uma URL de imagem (opcional)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: _pickCoverImage,
                    icon: const Icon(Icons.upload),
                    label: const Text('Upload'),
                  ),
                ],
              ),
              if (_pickedCoverName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.image, size: 16, color: Colors.green),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          _pickedCoverName!,
                          style: const TextStyle(fontSize: 12, color: Colors.green),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 16),
                        padding: EdgeInsets.zero,
                        onPressed: () => setState(() {
                          _pickedCoverFile = null;
                          _pickedCoverName = null;
                        }),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              const Text(
                'Capítulos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Adicionar Novo Capítulo'),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _chapterTitleController,
                        decoration: _dec('Título do capítulo'),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _chapterContentController,
                        maxLines: 6,
                        decoration: _dec('Conteúdo do capítulo (Markdown suportado)'),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _addChapter,
                          child: const Text('Adicionar Capítulo'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_chapters.isNotEmpty) ...[
                const SizedBox(height: 16),
                _label('Capítulos Adicionados (${_chapters.length})'),
                const SizedBox(height: 8),
                ..._chapters.asMap().entries.map((entry) {
                  final i = entry.key;
                  final ch = entry.value;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${i + 1}')),
                      title: Text(ch.title),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => setState(() => _chapters.removeAt(i)),
                      ),
                    ),
                  );
                }),
              ],
              const SizedBox(height: 24),
              Obx(() => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _articleController.isPublishing.value
                          ? null
                          : _publish,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: AppColors.primary,
                      ),
                      child: _articleController.isPublishing.value
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white),
                            )
                          : const Text(
                              'Publicar Artigo',
                              style: TextStyle(fontSize: 16, color: Colors.white),
                            ),
                    ),
                  )),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Text(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      );

  InputDecoration _dec(String hint) => InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      );
}
