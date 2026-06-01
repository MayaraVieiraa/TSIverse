import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/explore/explore_screen.dart';
import '../screens/library/library_screen.dart';
import '../screens/create/create_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/reader/reader_screen.dart';
import '../screens/article_detail/article_detail_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String explore = '/explore';
  static const String library = '/library';
  static const String create = '/create';
  static const String profile = '/profile';
  static const String articleDetail = '/article/:id';
  static const String reader = '/read/:id/:chapter';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(
        path: home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: explore,
        builder: (context, state) => const ExploreScreen(),
      ),
      GoRoute(
        path: library,
        builder: (context, state) => const LibraryScreen(),
      ),
      GoRoute(
        path: create,
        builder: (context, state) => const CreateScreen(),
      ),
      GoRoute(
        path: profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: articleDetail,
        builder: (context, state) {
          final articleId = state.pathParameters['id']!;
          return ArticleDetailScreen(articleId: articleId);
        },
      ),
      GoRoute(
        path: reader,
        builder: (context, state) {
          final articleId = state.pathParameters['id']!;
          final chapter = int.parse(state.pathParameters['chapter']!);
          return ReaderScreen(articleId: articleId, chapter: chapter);
        },
      ),
    ],
  );
}
