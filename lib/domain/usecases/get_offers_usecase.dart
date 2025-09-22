import '../entities/offer.dart';
import '../repositories/book_repository.dart';

class GetOffersUsecase {
  final BookRepository _repository;

  GetOffersUsecase(this._repository);

  Future<List<Offer>> call(
    String editionId, {
    String? bookTitle,
    String? isbn,
  }) async {
    if (editionId.trim().isEmpty) {
      throw ArgumentError('El ID de la edición no puede estar vacío');
    }
    print(
      '🎯 GetOffersUsecase - editionId: $editionId, bookTitle: $bookTitle, ISBN: $isbn',
    );
    return await _repository.getOffers(
      editionId,
      bookTitle: bookTitle,
      isbn: isbn,
    );
  }
}
