class GoogleBooksConfig {
  // TODO: Mover a variables de entorno o archivo de configuración
  static const String apiKey = 'AIzaSyCin2PC8maF8Vz3BNW6dqnjvVBpsWnQgRI';

  // URL base de Google Books API
  static const String baseUrl = 'https://www.googleapis.com/books/v1';

  // Configuración por defecto para búsquedas
  static const int defaultMaxResults = 20;
  static const String defaultPrintType = 'books';
  static const String defaultOrderBy = 'relevance';

  // Configuración de rate limiting (opcional)
  static const int maxRequestsPerMinute = 100;

  /// Valida si la API key está configurada correctamente
  static bool get isApiKeyConfigured {
    return apiKey.isNotEmpty && apiKey != 'YOUR_GOOGLE_BOOKS_API_KEY';
  }

  /// Obtiene la API key, lanzando una excepción si no está configurada
  static String getApiKey() {
    if (!isApiKeyConfigured) {
      throw Exception('Google Books API Key no configurada. '
          'Por favor, configura tu API key en lib/core/config/google_books_config.dart');
    }
    return apiKey;
  }
}
