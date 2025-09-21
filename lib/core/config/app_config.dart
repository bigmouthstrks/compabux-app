class AppConfig {
  static const String appName = 'Compabux';
  static const String appVersion = '1.0.0';

  // URLs de las tiendas
  static const Map<String, String> storeUrls = {
    'Antártica': 'https://www.antartica.cl',
    'BuscaLibre': 'https://www.buscalibre.cl',
  };

  // Configuración de la API
  static const bool useMockData = true;
  static const String apiBaseUrl = 'https://api.compabux.com';

  // Configuración de UI
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double spacing = 16.0;
}
