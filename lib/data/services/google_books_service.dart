import 'package:dio/dio.dart';
import '../../core/config/google_books_config.dart';
import '../models/google_books_model.dart';

class GoogleBooksService {
  final Dio _dio;
  static const String _baseUrl = GoogleBooksConfig.baseUrl;

  GoogleBooksService(this._dio);

  /// Busca libros en Google Books API
  Future<GoogleBooksSearchResponse> searchBooks(
    String query, {
    int maxResults = 20,
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/volumes',
        queryParameters: {
          'q': query,
          'maxResults': maxResults,
          'key': GoogleBooksConfig.getApiKey(),
          'printType': GoogleBooksConfig.defaultPrintType,
          'orderBy': GoogleBooksConfig.defaultOrderBy,
        },
      );

      return GoogleBooksSearchResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// Obtiene detalles de un libro específico por su ID
  Future<GoogleBooksVolume> getBookDetails(String volumeId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/volumes/$volumeId',
        queryParameters: {
          'key': GoogleBooksConfig.getApiKey(),
        },
      );

      return GoogleBooksVolume.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  /// Busca libros por ISBN
  Future<GoogleBooksSearchResponse> searchBooksByIsbn(String isbn) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/volumes',
        queryParameters: {
          'q': 'isbn:$isbn',
          'maxResults': 10,
          'key': GoogleBooksConfig.getApiKey(),
          'printType': GoogleBooksConfig.defaultPrintType,
        },
      );

      return GoogleBooksSearchResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Tiempo de conexión agotado con Google Books API');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 403) {
          return Exception('API Key de Google Books inválida o cuota excedida');
        } else if (statusCode == 400) {
          return Exception('Consulta inválida para Google Books API');
        }
        return Exception('Error del servidor Google Books: $statusCode');
      case DioExceptionType.cancel:
        return Exception('Solicitud cancelada');
      case DioExceptionType.connectionError:
        return Exception('Error de conexión con Google Books API');
      default:
        return Exception('Error inesperado con Google Books API');
    }
  }
}
