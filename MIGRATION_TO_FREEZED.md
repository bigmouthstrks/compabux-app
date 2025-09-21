# Migración a Freezed (Opcional)

La aplicación ya compila y funciona correctamente con clases normales. Sin embargo, si deseas usar Freezed para modelos inmutables y generación automática de código, sigue estos pasos:

## 1. Restaurar modelos con Freezed

Reemplaza los contenidos de estos archivos con las versiones con Freezed:

### lib/data/models/book_model.dart

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

@freezed
class BookModel with _$BookModel {
  const factory BookModel({
    required String id,
    required String title,
    required String author,
    required String coverUrl,
    required String description,
    required List<String> isbn,
    required List<EditionModel> editions,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);
}

@freezed
class EditionModel with _$EditionModel {
  const factory EditionModel({
    required String id,
    required String format,
    required String publisher,
    required String publishedDate,
    required int pageCount,
  }) = _EditionModel;

  factory EditionModel.fromJson(Map<String, dynamic> json) =>
      _$EditionModelFromJson(json);
}
```

### lib/data/models/offer_model.dart

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'book_model.dart';

part 'offer_model.freezed.dart';
part 'offer_model.g.dart';

@freezed
class OfferModel with _$OfferModel {
  const factory OfferModel({
    required String id,
    required String storeName,
    required int price,
    required String storeUrl,
    required bool inStock,
    required String editionId,
  }) = _OfferModel;

  factory OfferModel.fromJson(Map<String, dynamic> json) =>
      _$OfferModelFromJson(json);
}

@freezed
class SearchResponseModel with _$SearchResponseModel {
  const factory SearchResponseModel({
    required List<BookModel> books,
    required int totalResults,
  }) = _SearchResponseModel;

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseModelFromJson(json);
}
```

### lib/domain/entities/book.dart

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book.freezed.dart';

@freezed
class Book with _$Book {
  const factory Book({
    required String id,
    required String title,
    required String author,
    required String coverUrl,
    required String description,
    required List<String> isbn,
    required List<Edition> editions,
  }) = _Book;
}

@freezed
class Edition with _$Edition {
  const factory Edition({
    required String id,
    required String format,
    required String publisher,
    required String publishedDate,
    required int pageCount,
  }) = _Edition;
}
```

### lib/domain/entities/offer.dart

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'book.dart';

part 'offer.freezed.dart';

@freezed
class Offer with _$Offer {
  const factory Offer({
    required String id,
    required String storeName,
    required int price,
    required String storeUrl,
    required bool inStock,
    required String editionId,
  }) = _Offer;
}

@freezed
class SearchResult with _$SearchResult {
  const factory SearchResult({
    required List<Book> books,
    required int totalResults,
  }) = _SearchResult;
}
```

## 2. Generar archivos

Ejecuta el generador:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## 3. Beneficios de Freezed

- **Inmutabilidad**: Los objetos no pueden modificarse después de la creación
- **copyWith**: Método automático para crear copias con cambios
- **toString**: Implementación automática de toString
- **equality**: Comparación automática de objetos
- **JSON serialization**: Generación automática de fromJson/toJson

## 4. Alternativa sin Freezed

Si prefieres mantener el código actual sin Freezed, la aplicación funcionará perfectamente. Las clases normales ya incluyen todos los métodos necesarios.
