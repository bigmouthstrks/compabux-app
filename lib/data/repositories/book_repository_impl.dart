import 'package:dio/dio.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/offer.dart';
import '../../domain/repositories/book_repository.dart';
import '../models/book_model.dart';
import '../models/offer_model.dart';
import '../services/book_api_service.dart';

class BookRepositoryImpl implements BookRepository {
  final BookApiService _apiService;

  BookRepositoryImpl(this._apiService);

  @override
  Future<SearchResult> searchBooks(String query) async {
    try {
      final response = await _apiService.searchBooks(query);
      final books =
          response.books.map((model) => _mapBookModelToEntity(model)).toList();
      return SearchResult(books: books, totalResults: response.totalResults);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<Book> getBookDetail(String bookId) async {
    try {
      final model = await _apiService.getBookDetail(bookId);
      return _mapBookModelToEntity(model);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<List<Offer>> getOffers(String editionId) async {
    try {
      final models = await _apiService.getOffers(editionId);
      return models.map((model) => _mapOfferModelToEntity(model)).toList();
    } on DioException catch (e) {
      throw _handleDioException(e);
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

  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Tiempo de conexión agotado');
      case DioExceptionType.badResponse:
        return Exception('Error del servidor: ${e.response?.statusCode}');
      case DioExceptionType.cancel:
        return Exception('Solicitud cancelada');
      case DioExceptionType.connectionError:
        return Exception('Error de conexión');
      default:
        return Exception('Error inesperado');
    }
  }
}
