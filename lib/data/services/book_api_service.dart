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
}
