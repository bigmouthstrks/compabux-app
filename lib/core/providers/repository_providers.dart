import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../data/repositories/mock_book_repository_impl.dart';
import '../../data/services/book_api_service.dart';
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

// Provider para el repositorio
final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final mockService = ref.watch(mockBookApiServiceProvider);
  return MockBookRepositoryImpl(mockService);
});
