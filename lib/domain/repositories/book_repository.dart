import '../entities/book.dart';
import '../entities/offer.dart';

abstract class BookRepository {
  Future<SearchResult> searchBooks(String query);
  Future<Book> getBookDetail(String bookId);
  Future<List<Offer>> getOffers(
    String editionId, {
    String? bookTitle,
    String? isbn,
  });
}
