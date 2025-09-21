import '../entities/offer.dart';
import '../repositories/book_repository.dart';

class SearchBooksUsecase {
  final BookRepository _repository;

  SearchBooksUsecase(this._repository);

  Future<SearchResult> call(String query) async {
    if (query.trim().isEmpty) {
      throw ArgumentError('La consulta de búsqueda no puede estar vacía');
    }
    return await _repository.searchBooks(query);
  }
}
