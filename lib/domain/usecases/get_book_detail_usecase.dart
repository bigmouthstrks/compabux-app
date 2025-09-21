import '../entities/book.dart';
import '../repositories/book_repository.dart';

class GetBookDetailUsecase {
  final BookRepository _repository;

  GetBookDetailUsecase(this._repository);

  Future<Book> call(String bookId) async {
    if (bookId.trim().isEmpty) {
      throw ArgumentError('El ID del libro no puede estar vacío');
    }
    return await _repository.getBookDetail(bookId);
  }
}
