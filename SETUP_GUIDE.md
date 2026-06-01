# Guia de Configuração - TSIverse Flutter

## 🚀 Primeiros Passos

### 1. Pré-requisitos

Certifique-se de ter instalado:

- **Flutter SDK** (versão 3.0+): https://flutter.dev/docs/get-started/install
- **Dart SDK** (incluído no Flutter)
- **Git**: https://git-scm.com/
- **IDE**: VS Code, Android Studio ou IntelliJ IDEA

### 2. Verificar Instalação

```bash
flutter --version
dart --version
flutter doctor
```

O comando `flutter doctor` deve mostrar status verde para os componentes necessários.

### 3. Clonar o Projeto

```bash
git clone <seu-repositorio-url>
cd tsiverse
```

### 4. Instalar Dependências

```bash
flutter pub get
```

## 🔧 Configuração por Plataforma

### iOS

#### Pré-requisitos
- macOS 10.15 ou superior
- Xcode 12.0 ou superior
- CocoaPods

#### Configuração

```bash
# Navegar para o diretório iOS
cd ios

# Instalar dependências
pod install

# Voltar ao diretório raiz
cd ..
```

#### Executar

```bash
flutter run -d iPhone
```

#### Build para Produção

```bash
flutter build ios --release
```

### Android

#### Pré-requisitos
- Android SDK API 21 ou superior
- Android Studio
- Java Development Kit (JDK) 11+

#### Configuração

1. Abra Android Studio
2. Vá para: Tools → SDK Manager
3. Instale:
   - Android SDK Platform 31+
   - Android SDK Build-Tools 31+
   - Android Emulator

#### Executar

```bash
flutter run -d android
```

#### Build para Produção

```bash
flutter build apk --release
flutter build appbundle --release
```

### Web

#### Pré-requisitos
- Chrome ou Edge instalado

#### Executar

```bash
flutter run -d chrome
```

#### Build para Produção

```bash
flutter build web --release
```

## 📦 Estrutura de Diretórios

Após clonar, você terá:

```
tsiverse/
├── lib/                    # Código-fonte principal
├── test/                   # Testes unitários
├── android/                # Código específico do Android
├── ios/                    # Código específico do iOS
├── web/                    # Código específico da Web
├── pubspec.yaml           # Dependências do projeto
├── pubspec.lock           # Versões bloqueadas
├── README.md              # Documentação
└── DOCUMENTACAO_TECNICA.md # Documentação técnica
```

## 🎯 Configuração Inicial

### 1. Atualizar Dependências

```bash
flutter pub upgrade
```

### 2. Gerar Arquivos de Configuração

```bash
flutter pub run build_runner build
```

### 3. Verificar Erros

```bash
flutter analyze
```

## 🔐 Configuração de Autenticação

### Firebase (Recomendado)

1. Criar projeto no [Firebase Console](https://console.firebase.google.com)
2. Adicionar aplicativo Flutter
3. Baixar `google-services.json` (Android) e `GoogleService-Info.plist` (iOS)
4. Adicionar dependência:

```bash
flutter pub add firebase_core firebase_auth
```

5. Configurar em `main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}
```

## 🌐 Configuração de API

### Criar Arquivo de Configuração

Criar `lib/config/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://api.tsiverse.com';
  static const Duration timeout = Duration(seconds: 30);
  static const String apiVersion = 'v1';
}
```

### Implementar Serviço de API

Criar `lib/services/api_service.dart`:

```dart
import 'package:dio/dio.dart';
import '../config/api_config.dart';

class ApiService {
  late Dio _dio;
  
  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.timeout,
        receiveTimeout: ApiConfig.timeout,
      ),
    );
  }
  
  Future<dynamic> get(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      return response.data;
    } catch (e) {
      throw Exception('Erro na requisição: $e');
    }
  }
}
```

## 💾 Configuração de Armazenamento Local

### SharedPreferences

```dart
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }
  
  static Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
}
```

### Hive (Opcional, para dados mais complexos)

```bash
flutter pub add hive hive_flutter
flutter pub add -d hive_generator build_runner
```

## 🎨 Customização de Tema

Editar `lib/config/app_colors.dart`:

```dart
class AppColors {
  static const Color primary = Color(0xFF6366f1);
  static const Color secondary = Color(0xFF8b5cf6);
  // ... mais cores
}
```

## 🔔 Configuração de Notificações

```bash
flutter pub add flutter_local_notifications
```

Implementar em `lib/services/notification_service.dart`:

```dart
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  
  static Future<void> initialize() async {
    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettingsIOS = DarwinInitializationSettings();
    
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    
    await _plugin.initialize(initializationSettings);
  }
}
```

## 🧪 Configuração de Testes

### Estrutura de Testes

```bash
mkdir -p test/controllers test/models test/widgets
```

### Exemplo de Teste

Criar `test/controllers/article_controller_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:tsiverse/controllers/article_controller.dart';

void main() {
  group('ArticleController', () {
    late ArticleController controller;
    
    setUp(() {
      controller = ArticleController();
    });
    
    test('deve inicializar com artigos', () {
      expect(controller.articles.isNotEmpty, true);
    });
  });
}
```

Executar testes:

```bash
flutter test
```

## 📊 Configuração de Analytics

```bash
flutter pub add firebase_analytics
```

## 🔒 Variáveis de Ambiente

Criar `.env`:

```
API_BASE_URL=https://api.tsiverse.com
API_KEY=sua_chave_api
FIREBASE_PROJECT_ID=seu_projeto
```

Usar com `flutter_dotenv`:

```bash
flutter pub add flutter_dotenv
```

## 🚀 Configuração de CI/CD

### GitHub Actions

Criar `.github/workflows/flutter.yml`:

```yaml
name: Flutter CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  build:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v2
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.0.0'
    
    - name: Get dependencies
      run: flutter pub get
    
    - name: Run tests
      run: flutter test
    
    - name: Build APK
      run: flutter build apk --release
```

## 🐛 Troubleshooting

### Problema: "Flutter command not found"

**Solução**: Adicione Flutter ao PATH:

```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

### Problema: "Gradle build failed"

**Solução**: Limpe e reconstrua:

```bash
flutter clean
flutter pub get
flutter run
```

### Problema: "Pod install failed"

**Solução**:

```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
```

### Problema: "Null Safety errors"

**Solução**: Certifique-se de usar tipos nullable (`?`) corretamente.

## ✅ Checklist de Configuração

- [ ] Flutter SDK instalado e configurado
- [ ] Dependências instaladas com `flutter pub get`
- [ ] `flutter doctor` mostra tudo verde
- [ ] Emulador/Dispositivo conectado
- [ ] Projeto roda sem erros com `flutter run`
- [ ] Testes passam com `flutter test`
- [ ] Análise limpa com `flutter analyze`
- [ ] Configuração de API implementada
- [ ] Autenticação configurada
- [ ] Notificações configuradas

## 📚 Próximos Passos

1. Ler [README.md](README.md) para visão geral do projeto
2. Ler [DOCUMENTACAO_TECNICA.md](DOCUMENTACAO_TECNICA.md) para detalhes técnicos
3. Explorar `lib/` para entender a estrutura
4. Começar a desenvolver novas features!

## 🆘 Suporte

Se encontrar problemas:

1. Verifique [Flutter Troubleshooting Guide](https://flutter.dev/docs/testing/troubleshooting)
2. Procure por issues no repositório
3. Abra uma nova issue com detalhes do problema

---

**Versão**: 1.0.0  
**Última atualização**: Maio 2026
