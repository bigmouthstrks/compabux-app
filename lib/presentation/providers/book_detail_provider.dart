import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/book.dart';
import '../../domain/entities/offer.dart';
import '../../domain/usecases/get_book_detail_usecase.dart';
import '../../domain/usecases/get_offers_usecase.dart';
import '../../core/providers/repository_providers.dart';

final getBookDetailUsecaseProvider = Provider<GetBookDetailUsecase>((ref) {
  final repository = ref.watch(bookRepositoryProvider);
  return GetBookDetailUsecase(repository);
});

final getOffersUsecaseProvider = Provider<GetOffersUsecase>((ref) {
  final repository = ref.watch(bookRepositoryProvider);
  return GetOffersUsecase(repository);
});

final bookDetailProvider =
    FutureProvider.family<Book, String>((ref, bookId) async {
  final usecase = ref.watch(getBookDetailUsecaseProvider);
  return await usecase(bookId);
});

final offersProvider =
    FutureProvider.family<List<Offer>, String>((ref, editionId) async {
  final usecase = ref.watch(getOffersUsecaseProvider);
  return await usecase(editionId);
});

final offersWithTitleProvider = FutureProvider.family<List<Offer>,
    ({String editionId, String bookTitle, String? isbn})>((ref, params) async {
  final usecase = ref.watch(getOffersUsecaseProvider);
  return await usecase(
    params.editionId,
    bookTitle: params.bookTitle,
    isbn: params.isbn,
  );
});
