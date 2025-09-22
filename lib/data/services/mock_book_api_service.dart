import 'dart:async';
import 'dart:math';
import '../models/book_model.dart';
import '../models/offer_model.dart';
import 'mock_data.dart';

class MockBookApiService {
  static final Random _random = Random();

  Future<SearchResponseModel> searchBooks(String query) async {
    // Simular delay de red
    await Future.delayed(Duration(milliseconds: 500 + _random.nextInt(1000)));

    final filteredBooks = MockData.mockBooks
        .where(
          (book) =>
              book.title.toLowerCase().contains(query.toLowerCase()) ||
              book.author.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    return SearchResponseModel(
      books: filteredBooks,
      totalResults: filteredBooks.length,
    );
  }

  Future<BookModel> getBookDetail(String bookId) async {
    // Simular delay de red
    await Future.delayed(Duration(milliseconds: 300 + _random.nextInt(500)));

    final book = MockData.mockBooks.firstWhere(
      (book) => book.id == bookId,
      orElse: () => throw Exception('Libro no encontrado'),
    );

    return book;
  }

  Future<List<OfferModel>> getOffers(String editionId) async {
    // Simular delay de red
    await Future.delayed(Duration(milliseconds: 200 + _random.nextInt(300)));

    final offers = MockData.mockOffers[editionId] ?? [];
    return offers;
  }
}
