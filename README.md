# Compabux App

Un MVP de comparador de libros desarrollado en Flutter que permite buscar libros y comparar precios entre diferentes tiendas.

## Características

- 🔍 **Búsqueda de libros**: Busca libros por título o autor
- 📚 **Detalles del libro**: Visualiza información completa incluyendo descripción
- 💰 **Comparación de precios**: Compara precios entre diferentes tiendas
- 🏪 **Enlaces directos**: Acceso directo a las tiendas para comprar
- 📱 **UI moderna**: Interfaz limpia y moderna con Material Design 3

## Arquitectura

El proyecto utiliza **Clean Architecture** con las siguientes capas:

- **Presentation**: UI, widgets y providers (Riverpod)
- **Domain**: Entidades, casos de uso y repositorios
- **Data**: Modelos, servicios HTTP y repositorios de implementación

## Tecnologías utilizadas

- **Flutter 3.x** con null-safety
- **Riverpod** para gestión de estado
- **GoRouter** para navegación
- **Dio** para llamadas HTTP
- **CachedNetworkImage** para imágenes
- **Freezed + JSON Serializable** para modelos
- **URL Launcher** para abrir enlaces externos

## Configuración del proyecto

### Prerrequisitos

- Flutter SDK 3.x o superior
- Dart SDK 3.x o superior

### Instalación

1. **Clona el repositorio**:

   ```bash
   git clone <repository-url>
   cd compabux-app
   ```

2. **Instala las dependencias**:

   ```bash
   flutter pub get
   ```

3. **Genera los archivos de código**:

   ```bash
   flutter packages pub run build_runner build
   ```

4. **Ejecuta la aplicación**:
   ```bash
   flutter run
   ```

## Estructura del proyecto

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   ├── providers/
│   │   ├── dio_provider.dart
│   │   └── repository_providers.dart
│   └── router/
│       └── app_router.dart
├── data/
│   ├── models/
│   │   ├── book_model.dart
│   │   └── offer_model.dart
│   ├── repositories/
│   │   ├── book_repository_impl.dart
│   │   └── mock_book_repository_impl.dart
│   └── services/
│       ├── book_api_service.dart
│       ├── mock_book_api_service.dart
│       └── mock_data.dart
├── domain/
│   ├── entities/
│   │   ├── book.dart
│   │   └── offer.dart
│   ├── repositories/
│   │   └── book_repository.dart
│   └── usecases/
│       ├── search_books_usecase.dart
│       ├── get_book_detail_usecase.dart
│       └── get_offers_usecase.dart
├── presentation/
│   ├── pages/
│   │   ├── search_page.dart
│   │   └── book_detail_page.dart
│   ├── providers/
│   │   ├── search_provider.dart
│   │   └── book_detail_provider.dart
│   └── widgets/
│       ├── search_bar.dart
│       ├── book_card.dart
│       └── expandable_text.dart
└── main.dart
```

## Datos mock

La aplicación incluye datos mock con 5 libros clásicos:

- Cien años de soledad - Gabriel García Márquez
- 1984 - George Orwell
- El Quijote - Miguel de Cervantes
- Crimen y Castigo - Fiódor Dostoyevski
- Orgullo y Prejuicio - Jane Austen

Cada libro tiene ofertas de las tiendas **Antártica** y **BuscaLibre** con precios en pesos chilenos (CLP).

## Configuración de API

Para cambiar entre datos mock y API real, modifica la variable `isProduction` en `lib/core/providers/repository_providers.dart`:

```dart
final isProduction = false; // Cambiar a true para usar API real
```

## API Endpoints

La aplicación está diseñada para trabajar con los siguientes endpoints:

- `GET /search?q={query}` - Búsqueda de libros
- `GET /books/{bookId}` - Detalles de un libro
- `GET /editions/{editionId}/offers` - Ofertas de una edición

## Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/nueva-caracteristica`)
3. Commit tus cambios (`git commit -m 'Agrega nueva característica'`)
4. Push a la rama (`git push origin feature/nueva-caracteristica`)
5. Abre un Pull Request

## Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.
