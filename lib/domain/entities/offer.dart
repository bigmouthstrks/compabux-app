import 'book.dart';

class Offer {
  final String id;
  final String storeName;
  final int price;
  final String storeUrl;
  final bool inStock;
  final String editionId;

  const Offer({
    required this.id,
    required this.storeName,
    required this.price,
    required this.storeUrl,
    required this.inStock,
    required this.editionId,
  });
}

class SearchResult {
  final List<Book> books;
  final int totalResults;

  const SearchResult({
    required this.books,
    required this.totalResults,
  });
}
