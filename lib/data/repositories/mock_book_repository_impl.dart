import '../../domain/entities/book.dart';
import '../../domain/entities/offer.dart';
import '../../domain/repositories/book_repository.dart';
import '../models/book_model.dart';
import '../models/offer_model.dart';
import '../services/mock_book_api_service.dart';

class MockBookRepositoryImpl implements BookRepository {
  final MockBookApiService _apiService;

  MockBookRepositoryImpl(this._apiService);

  @override
  Future<SearchResult> searchBooks(String query) async {
    try {
      final response = await _apiService.searchBooks(query);
      final books =
          response.books.map((model) => _mapBookModelToEntity(model)).toList();
      return SearchResult(books: books, totalResults: response.totalResults);
    } catch (e) {
      throw Exception('Error en la búsqueda: ${e.toString()}');
    }
  }

  @override
  Future<Book> getBookDetail(String bookId) async {
    try {
      final model = await _apiService.getBookDetail(bookId);
      return _mapBookModelToEntity(model);
    } catch (e) {
      throw Exception('Error al obtener detalles del libro: ${e.toString()}');
    }
  }

  @override
  Future<List<Offer>> getOffers(String editionId,
      {String? bookTitle, String? isbn}) async {
    try {
      final models = await _apiService.getOffers(editionId);
      return models.map((model) => _mapOfferModelToEntity(model)).toList();
    } catch (e) {
      throw Exception('Error al obtener ofertas: ${e.toString()}');
    }
  }

  Book _mapBookModelToEntity(BookModel model) {
    return Book(
      id: model.id,
      title: model.title,
      author: model.author,
      coverUrl: model.coverUrl,
      description: model.description,
      isbn: model.isbn,
      editions: model.editions
          .map((edition) => Edition(
                id: edition.id,
                format: edition.format,
                publisher: edition.publisher,
                publishedDate: edition.publishedDate,
                pageCount: edition.pageCount,
              ))
          .toList(),
    );
  }

  Offer _mapOfferModelToEntity(OfferModel model) {
    return Offer(
      id: model.id,
      storeName: model.storeName,
      price: model.price,
      storeUrl: model.storeUrl,
      inStock: model.inStock,
      editionId: model.editionId,
    );
  }
}
