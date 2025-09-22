import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../data/repositories/book_repository_impl.dart';
import '../../data/repositories/mock_book_repository_impl.dart';
import '../../data/services/book_api_service.dart';
import '../../data/services/google_books_service.dart';
import '../../data/services/mock_book_api_service.dart';
import '../../domain/repositories/book_repository.dart';

// Provider para el servicio mock (para desarrollo)
final mockBookApiServiceProvider = Provider<MockBookApiService>((ref) {
  return MockBookApiService();
});

// Provider para el servicio real (para producción)
final bookApiServiceProvider = Provider<BookApiService>((ref) {
  // Para simplificar, usamos un Dio básico
  final dio = Dio();
  return BookApiService(dio);
});

// Provider para Google Books Service
final googleBooksServiceProvider = Provider<GoogleBooksService>((ref) {
  final dio = Dio();
  return GoogleBooksService(dio);
});

// Provider para el repositorio con Google Books
final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final bookApiService = ref.watch(bookApiServiceProvider);
  final googleBooksService = ref.watch(googleBooksServiceProvider);
  return BookRepositoryImpl(bookApiService, googleBooksService);
});

// Provider para el repositorio mock (para desarrollo)
final mockBookRepositoryProvider = Provider<BookRepository>((ref) {
  final mockService = ref.watch(mockBookApiServiceProvider);
  return MockBookRepositoryImpl(mockService);
});
