import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'config/app_colors.dart';
import 'controllers/theme_controller.dart';
import 'controllers/article_controller.dart';
import 'controllers/auth_controller.dart';
import 'firebase_options.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/explore/explore_screen.dart';
import 'screens/library/library_screen.dart';
import 'screens/create/create_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/reader/reader_screen.dart';
import 'screens/article_detail/article_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(ThemeController());
  Get.put(ArticleController());
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return MaterialApp.router(
          title: 'TSIverse',
          theme: _buildLightTheme(),
          darkTheme: _buildDarkTheme(),
          themeMode:
              themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          routerConfig: _buildRouter(authController),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }

  GoRouter _buildRouter(AuthController authController) {
    return GoRouter(
      initialLocation: '/',
      redirect: (context, state) {
        final isAuth = authController.isAuthenticated.value;
        final isAuthRoute = state.matchedLocation == '/login' ||
            state.matchedLocation == '/register';
        if (!isAuth && !isAuthRoute) return '/login';
        if (isAuth && isAuthRoute) return '/';
        return null;
      },
      refreshListenable: _AuthListenable(authController),
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/explore',
          builder: (context, state) => const ExploreScreen(),
        ),
        GoRoute(
          path: '/library',
          builder: (context, state) => const LibraryScreen(),
        ),
        GoRoute(
          path: '/create',
          builder: (context, state) => const CreateScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: '/article/:id',
          builder: (context, state) {
            final articleId = state.pathParameters['id']!;
            return ArticleDetailScreen(articleId: articleId);
          },
        ),
        GoRoute(
          path: '/reader',
          builder: (context, state) {
            final articleId = state.uri.queryParameters['id'] ?? '';
            final chapter =
                int.tryParse(state.uri.queryParameters['chapter'] ?? '1') ?? 1;
            return ReaderScreen(articleId: articleId, chapter: chapter);
          },
        ),
      ],
    );
  }

  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: const Color(0xFF1a1a1a),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF2a2a2a),
        foregroundColor: Colors.white,
        elevation: 1,
      ),
    );
  }
}

class _AuthListenable extends ChangeNotifier {
  _AuthListenable(AuthController auth) {
    ever(auth.isAuthenticated, (_) => notifyListeners());
  }
}
