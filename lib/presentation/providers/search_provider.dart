import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/offer.dart';
import '../../domain/usecases/search_books_usecase.dart';
import '../../core/providers/repository_providers.dart';

final searchBooksUsecaseProvider = Provider<SearchBooksUsecase>((ref) {
  final repository = ref.watch(bookRepositoryProvider);
  return SearchBooksUsecase(repository);
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<SearchResult>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    throw Exception('Consulta vacía');
  }

  final usecase = ref.watch(searchBooksUsecaseProvider);
  return await usecase(query);
});
