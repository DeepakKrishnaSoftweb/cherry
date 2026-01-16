/// This class contains a static constant representing the base URL for API requests in the application.
/// The base URL is the common prefix used in API endpoints.
abstract final class BaseUrl {
  /// The base URL for the API requests.
  static const String baseUrl = 'http://192.168.1.3:8080/api/';
  //static const String baseUrl = 'http://cold-snakes-draw.loca.lt/api/';

  //static const String baseUrl = 'http://localhost:3000/api/v1/ecommerce/';
  //static const String baseUrl = 'https://garbhsanskar.krishnasoftweb.com/api/';

  static String imageBaseUrl(String image) => 'http://192.168.1.3:8080/$image';
  //static String imageBaseUrl(String image) => 'http://cold-snakes-draw.loca.lt/$image';
  //static String imageBaseUrl(String image) => 'http://localhost:3000/$image';
  //static String imageBaseUrl(String image) => 'https://garbhsanskar.krishnasoftweb.com/$image';
}
