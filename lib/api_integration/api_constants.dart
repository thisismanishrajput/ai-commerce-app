class APIEndPoints {
  // Use based on environment
  // static String baseUrl = "http://192.168.31.69:3000";
  static String baseUrl = "http://localhost:3000"; // iOS simulator
  // static String baseUrl = "http://192.168.1.5:3000"; // Physical device

  static const int receiveTimeout = 15000;
  static const int connectionTimeout = 15000;
  static const int sendTimeOut = 30000;

  static String allProduct = '/api/products';
}
