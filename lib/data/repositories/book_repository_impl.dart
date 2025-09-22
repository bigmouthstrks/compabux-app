import 'package:dio/dio.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/offer.dart';
import '../../domain/repositories/book_repository.dart';
import '../models/book_model.dart';
import '../services/book_api_service.dart';
import '../services/google_books_service.dart';
import '../adapters/google_books_adapter.dart';

class BookRepositoryImpl implements BookRepository {
  final BookApiService _apiService;
  final GoogleBooksService _googleBooksService;

  BookRepositoryImpl(this._apiService, this._googleBooksService);

  @override
  Future<SearchResult> searchBooks(String query) async {
    try {
      // Usar búsqueda inteligente que detecta automáticamente ISBN vs texto
      final googleBooksResponse =
          await _googleBooksService.searchBooksIntelligent(query);

      // Filtrar libros válidos
      final validBooks =
          GoogleBooksAdapter.filterValidBooks(googleBooksResponse.items);

      // Convertir a nuestros modelos
      final books = GoogleBooksAdapter.toBookModelList(validBooks)
          .map((model) => _mapBookModelToEntity(model))
          .toList();

      return SearchResult(
        books: books,
        totalResults: googleBooksResponse.totalItems,
      );
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<Book> getBookDetail(String bookId) async {
    try {
      // Obtener detalles del libro desde Google Books
      final googleBook = await _googleBooksService.getBookDetails(bookId);
      final model = GoogleBooksAdapter.toBookModel(googleBook);
      return _mapBookModelToEntity(model);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<List<Offer>> getOffers(String editionId,
      {String? bookTitle, String? isbn}) async {
    try {
      // Usar el título del libro si está disponible, sino usar un título genérico
      final searchTitle = bookTitle ?? "Libro";
      print(
          '🔍 BookRepository - Buscando ofertas para: "$searchTitle" (bookTitle: $bookTitle, ISBN: $isbn)');

      final response =
          await _apiService.searchBooksWithScrapper(searchTitle, isbn: isbn);

      // Convertir las ofertas del scrapper a nuestras entidades
      return response.books
          .expand((book) => book.offers ?? [])
          .map((offer) => _mapScrapperOfferToEntity(offer, editionId))
          .toList();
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

  Offer _mapScrapperOfferToEntity(dynamic scrapperOffer, String editionId) {
    // Verificar que scrapperOffer no sea null
    if (scrapperOffer == null) {
      return Offer(
        id: 'unknown_${editionId}',
        storeName: 'Tienda desconocida',
        price: 0,
        storeUrl: '',
        inStock: false,
        editionId: editionId,
      );
    }

    // Si es un Map, acceder con corchetes
    if (scrapperOffer is Map<String, dynamic>) {
      return Offer(
        id: '${scrapperOffer['store'] ?? 'unknown'}_${editionId}',
        storeName:
            _formatStoreName(scrapperOffer['store'] ?? 'Tienda desconocida'),
        price: scrapperOffer['price'] ?? 0,
        storeUrl: scrapperOffer['url'] ?? '',
        inStock: scrapperOffer['status'] == 'success',
        editionId: editionId,
      );
    }

    // Si es un objeto ScrapperOffer, acceder con propiedades
    return Offer(
      id: '${scrapperOffer.store ?? 'unknown'}_${editionId}',
      storeName: _formatStoreName(scrapperOffer.store ?? 'Tienda desconocida'),
      price: scrapperOffer.price ?? 0,
      storeUrl: scrapperOffer.url ?? '',
      inStock: scrapperOffer.status == 'success',
      editionId: editionId,
    );
  }

  /// Formatea el nombre de la tienda con la primera letra mayúscula
  String _formatStoreName(String storeName) {
    if (storeName.isEmpty) return 'Tienda desconocida';

    // Mapeo de nombres conocidos
    final storeNameMap = {
      'buscalibre': 'BuscaLibre',
      'antartica': 'Antártica',
      'casadellibro': 'Casa del Libro',
      'fnac': 'Fnac',
      'elcorteingles': 'El Corte Inglés',
    };

    final lowerStoreName = storeName.toLowerCase();
    return storeNameMap[lowerStoreName] ??
        storeName[0].toUpperCase() + storeName.substring(1).toLowerCase();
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
