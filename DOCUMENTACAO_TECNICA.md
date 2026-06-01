# TSIverse - Documentação Técnica Flutter

## 📚 Visão Geral da Arquitetura

O projeto TSIverse é uma aplicação Flutter multiplataforma que segue a arquitetura MVVM (Model-View-ViewModel) com o padrão GetX para state management.

## 🏗️ Arquitetura

### Camadas

```
Presentation Layer (UI)
    ↓
Business Logic Layer (Controllers)
    ↓
Data Layer (Models & Services)
```

### Padrões Utilizados

1. **GetX**: State management e injeção de dependências
2. **Go Router**: Roteamento declarativo
3. **Repository Pattern**: Abstração de dados
4. **Singleton Pattern**: Controllers como singletons

## 🎯 Componentes Principais

### Controllers (Business Logic)

#### ThemeController
Gerencia o tema da aplicação (claro/escuro) com persistência em SharedPreferences.

```dart
class ThemeController extends GetxController {
  bool get isDarkMode => _isDarkMode;
  Future<void> toggleTheme() async { ... }
}
```

#### ArticleController
Gerencia o estado dos artigos, busca, filtros e favoritos.

```dart
class ArticleController extends GetxController {
  RxList<Article> articles;
  RxString searchQuery;
  Rx<ArticleCategory?> selectedCategory;
  RxSet<String> favorites;
}
```

#### AuthController
Gerencia autenticação e dados do usuário.

```dart
class AuthController extends GetxController {
  Rx<User?> currentUser;
  RxBool isAuthenticated;
}
```

### Models

#### Article
```dart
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
}
```

#### Author
```dart
class Author {
  final String id;
  final String name;
  final String avatar;
  final String bio;
  final int followers;
}
```

#### Chapter
```dart
class Chapter {
  final String id;
  final String title;
  final String content;
  final int order;
}
```

#### User
```dart
class User {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final String bio;
  final int followers;
  final int following;
}
```

### Widgets Reutilizáveis

#### ArticleCard
Card que exibe informações resumidas de um artigo com imagem, título, autor e tags.

#### AppDrawer
Drawer de navegação com menu principal, informações do usuário e seletor de tema.

## 🔄 Fluxo de Dados

### Busca de Artigos

```
User Input (SearchBar)
    ↓
ArticleController.setSearchQuery()
    ↓
_filterArticles() (Reactive)
    ↓
filteredArticles.value updated
    ↓
UI rebuilds (Obx)
```

### Adicionar Favorito

```
User Tap (Heart Icon)
    ↓
ArticleController.toggleFavorite()
    ↓
favorites.add/remove()
    ↓
UI updates (Obx)
```

## 🎨 Sistema de Temas

### Light Theme
```dart
ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.background,
)
```

### Dark Theme
```dart
ThemeData(
  brightness: Brightness.dark,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.darkBackground,
)
```

## 🔀 Roteamento

Usando Go Router para navegação declarativa:

```dart
GoRoute(
  path: '/article/:id',
  builder: (context, state) {
    final articleId = state.pathParameters['id']!;
    return ArticleDetailScreen(articleId: articleId);
  },
)
```

## 💾 Persistência de Dados

### SharedPreferences
- Tema (claro/escuro)
- Preferências do usuário

### Hive (Opcional)
Para cache local de artigos e dados offline.

## 🌐 Integração com API

### Estrutura Recomendada

```dart
// lib/services/api_service.dart
class ApiService {
  static const String baseUrl = 'https://api.tsiverse.com';
  final Dio _dio = Dio();
  
  Future<List<Article>> getArticles() async {
    try {
      final response = await _dio.get('$baseUrl/articles');
      return (response.data as List)
        .map((e) => Article.fromJson(e))
        .toList();
    } catch (e) {
      throw Exception('Erro ao buscar artigos: $e');
    }
  }
}
```

### Atualizar Controllers

```dart
class ArticleController extends GetxController {
  final ApiService _apiService = ApiService();
  
  @override
  void onInit() {
    super.onInit();
    fetchArticles();
  }
  
  Future<void> fetchArticles() async {
    try {
      final articles = await _apiService.getArticles();
      this.articles.value = articles;
    } catch (e) {
      Get.snackbar('Erro', 'Falha ao carregar artigos');
    }
  }
}
```

## 🔐 Autenticação

### Implementar com Firebase

```dart
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      throw Exception('Erro ao fazer login: $e');
    }
  }
}
```

## 📊 Gerenciamento de Estado

### Reactive Programming com GetX

```dart
// Observar mudanças
Obx(() => Text(articleController.searchQuery.value));

// Escutar mudanças
ever(articleController.selectedCategory, (category) {
  // Fazer algo quando categoria mudar
});

// Executar uma vez
once(articleController.articles, (articles) {
  // Executar apenas uma vez
});
```

## 🎯 Performance

### Otimizações Implementadas

1. **Lazy Loading**: Imagens carregadas sob demanda com CachedNetworkImage
2. **Reactive Updates**: Apenas widgets observados são reconstruídos
3. **Code Splitting**: Cada tela é um arquivo separado
4. **Asset Optimization**: Imagens otimizadas para web

### Recomendações

1. Usar `const` para widgets imutáveis
2. Evitar rebuilds desnecessários com `Obx`
3. Implementar paginação para listas grandes
4. Usar `ListView.builder` em vez de `ListView`

## 🧪 Testes

### Estrutura de Testes

```
test/
├── controllers/
│   ├── article_controller_test.dart
│   ├── auth_controller_test.dart
│   └── theme_controller_test.dart
├── models/
│   ├── article_model_test.dart
│   └── user_model_test.dart
└── widgets/
    └── article_card_test.dart
```

### Exemplo de Teste

```dart
void main() {
  group('ArticleController', () {
    late ArticleController controller;
    
    setUp(() {
      controller = ArticleController();
    });
    
    test('filterArticles deve filtrar por categoria', () {
      controller.setSelectedCategory(ArticleCategory.frontend);
      expect(controller.filteredArticles.length, 2);
    });
  });
}
```

## 🚀 Build e Deploy

### Configuração de Versão

Editar `pubspec.yaml`:
```yaml
version: 1.0.0+1
```

### iOS

```bash
flutter build ios --release
# Usar Xcode para configurar certificados e provisioning profiles
```

### Android

```bash
# Gerar keystore
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### Web

```bash
flutter build web --release
# Arquivos em build/web/
```

## 📱 Responsividade

### Breakpoints

```dart
class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
    MediaQuery.of(context).size.width < 600;
  
  static bool isTablet(BuildContext context) =>
    MediaQuery.of(context).size.width >= 600 &&
    MediaQuery.of(context).size.width < 1200;
  
  static bool isDesktop(BuildContext context) =>
    MediaQuery.of(context).size.width >= 1200;
}
```

## 🔍 Debugging

### Ferramentas

1. **Flutter DevTools**: `flutter pub global activate devtools`
2. **Android Studio Debugger**: Breakpoints e step-through
3. **Logs**: `print()`, `debugPrint()`, `log()`

### Exemplo de Log

```dart
import 'dart:developer' as developer;

developer.log('Artigo carregado: ${article.title}');
```

## 📚 Recursos

- [Flutter Documentation](https://flutter.dev/docs)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Go Router](https://pub.dev/packages/go_router)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 🤝 Boas Práticas

1. **Nomeação**: Use camelCase para variáveis, PascalCase para classes
2. **Comentários**: Documente código complexo
3. **Formatação**: Use `dart format`
4. **Análise**: Execute `flutter analyze`
5. **Testes**: Mantenha cobertura de testes acima de 80%

## 🐛 Troubleshooting Comum

### Erro: "Null Safety"
Certifique-se de usar `?` para tipos nullable e `!` para assertions.

### Erro: "State not updating"
Certifique-se de usar `.value =` para atualizar valores Rx.

### Erro: "Image not loading"
Verifique a URL e permissões de rede no AndroidManifest.xml.

---

**Versão**: 1.0.0  
**Última atualização**: Maio 2026
