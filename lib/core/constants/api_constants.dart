class ApiConstants {
  static const String baseUrl = 'https://api.compabux.com';

  static const String searchEndpoint = '/search';
  static const String bookDetailEndpoint = '/books';
  static const String offersEndpoint = '/editions';

  static String searchUrl(String query) => '$baseUrl$searchEndpoint?q=$query';
  static String bookDetailUrl(String bookId) =>
      '$baseUrl$bookDetailEndpoint/$bookId';
  static String offersUrl(String editionId) =>
      '$baseUrl$offersEndpoint/$editionId/offers';
}
