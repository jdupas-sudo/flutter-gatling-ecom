class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api-ecomm.gatling.io';
  static const String imageBaseUrl = 'https://ecomm.gatling.io/assets/images';

  // Endpoints
  static const String session = '/session';
  static const String products = '/products';
  static const String login = '/login';
  static const String cart = '/cart';
  static const String checkout = '/checkout';

  // Pagination
  static const int productsPerPage = 8;
}
