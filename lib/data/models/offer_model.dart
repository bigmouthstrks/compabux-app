import 'book_model.dart';

class OfferModel {
  final String id;
  final String storeName;
  final int price;
  final String storeUrl;
  final bool inStock;
  final String editionId;

  const OfferModel({
    required this.id,
    required this.storeName,
    required this.price,
    required this.storeUrl,
    required this.inStock,
    required this.editionId,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] as String,
      storeName: json['storeName'] as String,
      price: json['price'] as int,
      storeUrl: json['storeUrl'] as String,
      inStock: json['inStock'] as bool,
      editionId: json['editionId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeName': storeName,
      'price': price,
      'storeUrl': storeUrl,
      'inStock': inStock,
      'editionId': editionId,
    };
  }
}

class SearchResponseModel {
  final List<BookModel> books;
  final int totalResults;

  const SearchResponseModel({
    required this.books,
    required this.totalResults,
  });

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchResponseModel(
      books: (json['books'] as List)
          .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalResults: json['totalResults'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'books': books.map((e) => e.toJson()).toList(),
      'totalResults': totalResults,
    };
  }
}
