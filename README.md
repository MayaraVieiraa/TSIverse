# TSIverse - Plataforma de Compartilhamento de Conhecimento em TI

Uma aplicação Flutter multiplataforma (iOS, Android e Web) para compartilhamento de artigos e conhecimento na área de Tecnologia da Informação, focada no curso de TSI.

## 🚀 Características

- ✅ **Feed de Artigos**: Visualize todos os artigos disponíveis com busca e filtros
- ✅ **Explorar por Categoria**: Navegue por artigos organizados em categorias (Frontend, Backend, Database, Mobile, IA)
- ✅ **Biblioteca Pessoal**: Salve seus artigos favoritos para leitura posterior
- ✅ **Criar Artigos**: Publique novos artigos com suporte a Markdown e múltiplos capítulos
- ✅ **Leitor Avançado**: Leia artigos com índice de capítulos e navegação fluida
- ✅ **Perfil de Usuário**: Gerencie seu perfil e acompanhe suas publicações
- ✅ **Tema Claro/Escuro**: Alterne entre temas com persistência de preferências
- ✅ **Multiplataforma**: Funciona em iOS, Android e Web
- ✅ **Design Responsivo**: Interface adaptada para diferentes tamanhos de tela

## 📋 Pré-requisitos

- Flutter 3.0 ou superior
- Dart 3.0 ou superior
- Xcode (para iOS)
- Android Studio (para Android)
- VS Code ou Android Studio como IDE

## 🔧 Instalação e Configuração

### 1. Clonar o Repositório

```bash
git clone <seu-repositorio>
cd tsiverse
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Gerar Arquivos de Configuração (se necessário)

```bash
flutter pub run build_runner build
```

## 🏃 Executar a Aplicação

### iOS

```bash
flutter run -d iPhone
```

### Android

```bash
flutter run -d android
```

### Web

```bash
flutter run -d chrome
```

### Todos os Dispositivos

```bash
flutter run
```

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                 # Entry point da aplicação
├── config/
│   ├── app_colors.dart      # Definição de cores e temas
│   └── app_routes.dart      # Configuração de rotas
├── models/
│   ├── article_model.dart   # Modelo de Artigo
│   ├── author_model.dart    # Modelo de Autor
│   ├── chapter_model.dart   # Modelo de Capítulo
│   └── user_model.dart      # Modelo de Usuário
├── controllers/
│   ├── theme_controller.dart    # Gerenciamento de tema
│   ├── article_controller.dart  # Gerenciamento de artigos
│   └── auth_controller.dart     # Gerenciamento de autenticação
├── screens/
│   ├── home/
│   ├── explore/
│   ├── library/
│   ├── create/
│   ├── profile/
│   ├── reader/
│   └── article_detail/
├── widgets/
│   ├── article_card.dart    # Card reutilizável de artigo
│   └── app_drawer.dart      # Drawer de navegação
└── data/
    └── mock_data.dart       # Dados de exemplo

pubspec.yaml                 # Dependências do projeto
```

## 🎯 Principais Dependências

- **get**: State management e navegação
- **go_router**: Roteamento avançado
- **google_fonts**: Tipografia customizada
- **cached_network_image**: Cache de imagens
- **flutter_markdown**: Renderização de Markdown
- **shared_preferences**: Armazenamento local
- **http/dio**: Requisições HTTP

## 📱 Telas Principais

### Home
- Feed com todos os artigos
- Busca em tempo real
- Filtros por categoria
- Grid responsivo de artigos

### Explorar
- Artigos organizados por categoria
- Contagem de artigos por categoria
- Navegação intuitiva

### Biblioteca
- Artigos salvos como favoritos
- Gerenciamento de favoritos
- Acesso rápido aos artigos preferidos

### Criar Artigo
- Editor de artigos com suporte a Markdown
- Adição de múltiplos capítulos
- Seleção de categoria e tags
- Publicação com validação

### Perfil
- Informações do usuário
- Estatísticas de publicações
- Artigos publicados
- Edição de perfil

### Leitor
- Visualização de artigos com Markdown renderizado
- Navegação entre capítulos
- Índice de capítulos em modal
- Indicador de progresso

### Detalhes do Artigo
- Informações completas do artigo
- Dados do autor
- Estatísticas
- Prévia de capítulos

## 🎨 Tema e Customização

### Cores Principais
- **Primary**: Indigo (#6366f1)
- **Secondary**: Purple (#8b5cf6)
- **Accent**: Green (#10b981)

### Categorias de Cores
- **Frontend**: Azul
- **Backend**: Roxo
- **Database**: Verde
- **Mobile**: Laranja
- **IA**: Rosa

## 💾 Dados Mock

A aplicação inclui dados de exemplo com:
- 6 artigos de exemplo
- 6 autores com informações completas
- 3 capítulos por artigo
- Suporte a busca e filtros

Para integrar com um backend real, substitua `lib/data/mock_data.dart` com chamadas de API.

## 🔐 Autenticação

Atualmente, a autenticação é simulada. Para implementar autenticação real:

1. Integre com Firebase Authentication
2. Implemente OAuth2
3. Use JWT tokens
4. Atualize `AuthController`

## 🌐 Integração com Backend

Para conectar com um backend real:

1. Crie um serviço API em `lib/services/api_service.dart`
2. Substitua as chamadas mock nos controllers
3. Implemente tratamento de erros
4. Adicione loading states

Exemplo:

```dart
class ApiService {
  static const String baseUrl = 'https://api.tsiverse.com';
  
  Future<List<Article>> getArticles() async {
    final response = await http.get(Uri.parse('$baseUrl/articles'));
    // Processar resposta
  }
}
```

## 🧪 Testes

Para adicionar testes:

```bash
flutter test
```

## 📦 Build para Produção

### iOS

```bash
flutter build ios --release
```

### Android

```bash
flutter build apk --release
flutter build appbundle --release
```

### Web

```bash
flutter build web --release
```

## 🚀 Deploy

### Firebase Hosting (Web)

```bash
flutter build web
firebase deploy
```

### App Store (iOS)

```bash
flutter build ios --release
# Usar Xcode para upload
```

### Google Play (Android)

```bash
flutter build appbundle --release
# Usar Google Play Console para upload
```

## 🐛 Troubleshooting

### Problema: Imagens não carregam

**Solução**: Verifique a conexão com a internet e as URLs das imagens.

### Problema: Erro de dependências

**Solução**: Execute `flutter pub get` e `flutter pub upgrade`

### Problema: Build falha

**Solução**: Limpe o cache com `flutter clean` e tente novamente

## 📚 Recursos Adicionais

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language](https://dart.dev)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Go Router](https://pub.dev/packages/go_router)

## 🤝 Contribuindo

1. Faça um Fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

## 👨‍💻 Autor

TSIverse - Plataforma Educacional para Estudantes de TI

## 📞 Suporte

Para suporte, abra uma issue no repositório ou entre em contato com a equipe de desenvolvimento.

---

**Versão**: 1.0.0  
**Última atualização**: Maio 2026
