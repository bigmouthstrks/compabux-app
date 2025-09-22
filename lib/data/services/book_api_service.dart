import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../models/book_model.dart';
import '../models/offer_model.dart';

class BookApiService {
  final Dio _dio;

  BookApiService(this._dio);

  Future<SearchResponseModel> searchBooks(String query) async {
    final response = await _dio.get(
      ApiConstants.searchUrl(query),
    );
    return SearchResponseModel.fromJson(response.data);
  }

  Future<BookModel> getBookDetail(String bookId) async {
    final response = await _dio.get(
      ApiConstants.bookDetailUrl(bookId),
    );
    return BookModel.fromJson(response.data);
  }

  Future<List<OfferModel>> getOffers(String editionId) async {
    final response = await _dio.get(
      ApiConstants.offersUrl(editionId),
    );
    return (response.data as List)
        .map((json) => OfferModel.fromJson(json))
        .toList();
  }

  /// Busca libros usando el scrapper (llama a nuestra API NestJS)
  Future<ScrapperSearchResponse> searchBooksWithScrapper(String bookName,
      {String? isbn}) async {
    final response = await _dio.post(
      'http://localhost:5001/search/books', // URL de nuestra API NestJS
      data: {
        'bookName': bookName,
        if (isbn != null) 'isbn': isbn,
      },
    );
    return ScrapperSearchResponse.fromJson(response.data);
  }
}

/// Modelo para la respuesta del scrapper
class ScrapperSearchResponse {
  final bool success;
  final String message;
  final List<ScrapperBook> books;
  final int processingTime;
  final String timestamp;

  const ScrapperSearchResponse({
    required this.success,
    required this.message,
    required this.books,
    required this.processingTime,
    required this.timestamp,
  });

  factory ScrapperSearchResponse.fromJson(Map<String, dynamic> json) {
    return ScrapperSearchResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      books: (json['books'] as List<dynamic>?)
              ?.map(
                  (book) => ScrapperBook.fromJson(book as Map<String, dynamic>))
              .toList() ??
          [],
      processingTime: json['processingTime'] as int? ?? 0,
      timestamp: json['timestamp'] as String? ?? '',
    );
  }
}

class ScrapperBook {
  final String title;
  final String author;
  final List<ScrapperOffer>? offers;
  final double? bestPrice;
  final String? bestStore;
  final int? offerCount;

  const ScrapperBook({
    required this.title,
    required this.author,
    this.offers,
    this.bestPrice,
    this.bestStore,
    this.offerCount,
  });

  factory ScrapperBook.fromJson(Map<String, dynamic> json) {
    return ScrapperBook(
      title: json['title'] as String? ?? '',
      author: json['author'] as String? ?? '',
      offers: (json['offers'] as List<dynamic>?)
          ?.map(
              (offer) => ScrapperOffer.fromJson(offer as Map<String, dynamic>))
          .toList(),
      bestPrice: (json['bestPrice'] as num?)?.toDouble(),
      bestStore: json['bestStore'] as String?,
      offerCount: json['offerCount'] as int?,
    );
  }
}

class ScrapperOffer {
  final String store;
  final int price;
  final String? isbn;
  final String status;
  final String? url;

  const ScrapperOffer({
    required this.store,
    required this.price,
    this.isbn,
    required this.status,
    this.url,
  });

  factory ScrapperOffer.fromJson(Map<String, dynamic> json) {
    return ScrapperOffer(
      store: json['store'] as String? ?? '',
      price: json['price'] as int? ?? 0,
      isbn: json['isbn'] as String?,
      status: json['status'] as String? ?? '',
      url: json['url'] as String?,
    );
  }
}
