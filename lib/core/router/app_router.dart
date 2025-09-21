import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/pages/search_page.dart';
import '../../presentation/pages/book_detail_page.dart';

class AppRouter {
  static const String searchRoute = '/';
  static const String bookDetailRoute = '/book/:bookId';

  static final GoRouter router = GoRouter(
    initialLocation: searchRoute,
    routes: [
      GoRoute(
        path: searchRoute,
        name: 'search',
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: bookDetailRoute,
        name: 'book-detail',
        builder: (context, state) {
          final bookId = state.pathParameters['bookId']!;
          return BookDetailPage(bookId: bookId);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Página no encontrada: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(searchRoute),
              child: const Text('Volver al inicio'),
            ),
          ],
        ),
      ),
    ),
  );
}
