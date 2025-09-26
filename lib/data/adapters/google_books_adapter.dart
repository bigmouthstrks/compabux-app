import '../models/google_books_model.dart';
import '../models/book_model.dart';

class GoogleBooksAdapter {
  /// Convierte un GoogleBooksVolume a nuestro BookModel
  static BookModel toBookModel(GoogleBooksVolume googleBook) {
    final volumeInfo = googleBook.volumeInfo;

    // Crear ediciones basadas en la información disponible
    final editions = <EditionModel>[];

    // Crear una edición principal con la información disponible
    final edition = EditionModel(
      id: googleBook.id, // Usar el ID de Google Books como ID de edición
      format: _determineFormat(volumeInfo),
      publisher: volumeInfo.publisher ?? 'Editorial desconocida',
      publishedDate: volumeInfo.publishedDate ?? '',
      pageCount: volumeInfo.pageCount ?? 0,
    );
    editions.add(edition);

    // Obtener ISBNs disponibles
    final isbns = <String>[];
    if (volumeInfo.isbn13 != null) isbns.add(volumeInfo.isbn13!);
    if (volumeInfo.isbn10 != null) isbns.add(volumeInfo.isbn10!);

    final imageUrl = _getBestImageUrl(volumeInfo);
    print('🖼️ Imagen URL para ${volumeInfo.title}: $imageUrl');
    print('🖼️ ImageLinks disponibles: ${volumeInfo.imageLinks?.toJson()}');
    print('🖼️ bestImageUrl: ${volumeInfo.bestImageUrl}');

    return BookModel(
      id: googleBook.id,
      title: volumeInfo.title,
      author: volumeInfo.primaryAuthor,
      coverUrl: imageUrl,
      description: volumeInfo.description ?? 'Descripción no disponible',
      isbn: isbns,
      editions: editions,
    );
  }

  /// Convierte una lista de GoogleBooksVolume a lista de BookModel
  static List<BookModel> toBookModelList(List<GoogleBooksVolume> googleBooks) {
    return googleBooks.map((googleBook) => toBookModel(googleBook)).toList();
  }

  /// Determina el formato del libro basado en la información disponible
  static String _determineFormat(GoogleBooksVolumeInfo volumeInfo) {
    // Si hay información de categorías, intentar determinar el formato
    if (volumeInfo.categories != null) {
      final categories = volumeInfo.categories!.join(' ').toLowerCase();

      if (categories.contains('hardcover') ||
          categories.contains('tapa dura')) {
        return 'Tapa dura';
      } else if (categories.contains('paperback') ||
          categories.contains('tapa blanda')) {
        return 'Tapa blanda';
      } else if (categories.contains('ebook') ||
          categories.contains('digital')) {
        return 'E-book';
      }
    }

    // Si hay información de printType
    if (volumeInfo.printType != null) {
      switch (volumeInfo.printType!.toLowerCase()) {
        case 'book':
          return 'Libro físico';
        case 'magazine':
          return 'Revista';
        default:
          return 'Libro';
      }
    }

    // Por defecto, asumir tapa blanda
    return 'Tapa blanda';
  }

  /// Obtiene la mejor URL de imagen disponible con estrategias de fallback
  static String _getBestImageUrl(GoogleBooksVolumeInfo volumeInfo) {
    // Estrategia 1: Intentar con diferentes tamaños de imagen (más confiables)
    final imageLinks = volumeInfo.imageLinks;
    if (imageLinks != null) {
      // Probar en orden de preferencia, pero con URLs más simples
      final urls = [
        imageLinks.thumbnail, // Más confiable que large
        imageLinks.smallThumbnail,
        imageLinks.small,
        imageLinks.medium,
        imageLinks.large,
      ].where((url) => url != null && url.isNotEmpty).cast<String>();

      for (final url in urls) {
        if (_isValidImageUrl(url)) {
          return _cleanImageUrl(url);
        }
      }
    }

    // Estrategia 2: Usar bestImageUrl del modelo (ya limpio)
    final bestUrl = volumeInfo.bestImageUrl;
    if (bestUrl != null && bestUrl.isNotEmpty) {
      return bestUrl;
    }

    // Estrategia 3: URL por defecto (más confiable que generar URLs)
    return _getDefaultCoverUrl();
  }

  /// Limpia una URL de imagen para hacerla más confiable
  static String _cleanImageUrl(String url) {
    try {
      final uri = Uri.parse(url);

      // Si es de Google Books, usar un proxy para evitar CORS
      if (uri.host.contains('books.google.com')) {
        // Usar un proxy de imágenes para evitar problemas de CORS en Flutter web
        return _getProxyImageUrl(url);
      }

      return url;
    } catch (e) {
      return url;
    }
  }

  /// Obtiene una URL de imagen a través de un proxy para evitar CORS
  static String _getProxyImageUrl(String originalUrl) {
    // Usar un servicio de proxy de imágenes público
    final encodedUrl = Uri.encodeComponent(originalUrl);
    return 'https://images.weserv.nl/?url=$encodedUrl&w=300&h=400&fit=cover';
  }

  /// Valida si una URL de imagen es válida
  static bool _isValidImageUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.scheme == 'https' &&
          (uri.host.contains('books.google.com') ||
              uri.host.contains('books.googleusercontent.com') ||
              uri.host.contains('via.placeholder.com'));
    } catch (e) {
      return false;
    }
  }

  /// Obtiene una URL de portada por defecto si no hay imagen disponible
  static String _getDefaultCoverUrl() {
    // Usar un placeholder simple que siempre funciona
    return 'https://via.placeholder.com/300x400/cccccc/666666?text=Sin+Portada';
  }

  /// Extrae información adicional útil de Google Books
  static Map<String, dynamic> extractAdditionalInfo(
      GoogleBooksVolume googleBook) {
    final volumeInfo = googleBook.volumeInfo;

    return {
      'googleBooksId': googleBook.id,
      'language': volumeInfo.language,
      'categories': volumeInfo.categories,
      'averageRating': volumeInfo.averageRating,
      'ratingsCount': volumeInfo.ratingsCount,
      'previewLink': volumeInfo.previewLink,
      'infoLink': volumeInfo.infoLink,
      'canonicalVolumeLink': volumeInfo.canonicalVolumeLink,
      'maturityRating': volumeInfo.maturityRating,
      'isEbook': googleBook.saleInfo?.isEbook ?? false,
      'buyLink': googleBook.saleInfo?.buyLink,
      'listPrice': googleBook.saleInfo?.listPrice?.amount,
      'currencyCode': googleBook.saleInfo?.listPrice?.currencyCode,
    };
  }

  /// Valida si un libro de Google Books es válido para nuestro uso
  static bool isValidBook(GoogleBooksVolume googleBook) {
    final volumeInfo = googleBook.volumeInfo;

    // Debe tener título y al menos un autor
    if (volumeInfo.title.isEmpty || volumeInfo.authors.isEmpty) {
      return false;
    }

    // Debe ser un libro (no revista)
    if (volumeInfo.printType != null &&
        volumeInfo.printType!.toLowerCase() != 'book') {
      return false;
    }

    return true;
  }

  /// Filtra libros válidos de una lista de Google Books
  static List<GoogleBooksVolume> filterValidBooks(
      List<GoogleBooksVolume> googleBooks) {
    return googleBooks.where((book) => isValidBook(book)).toList();
  }
}
