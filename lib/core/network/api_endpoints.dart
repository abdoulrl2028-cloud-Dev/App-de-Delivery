class ApiEndpoints {
  // Base URL
  static const String baseUrl = 'https://api.example.com/api';

  // Auth endpoints
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String logout = '$baseUrl/auth/logout';
  static const String refreshToken = '$baseUrl/auth/refresh';
  static const String verifyEmail = '$baseUrl/auth/verify-email';
  static const String forgotPassword = '$baseUrl/auth/forgot-password';
  static const String resetPassword = '$baseUrl/auth/reset-password';

  // Products endpoints
  static const String getProducts = '$baseUrl/products';
  static String getProductById(String id) => '$baseUrl/products/$id';
  static const String getCategories = '$baseUrl/categories';
  static String getCategoryById(String id) => '$baseUrl/categories/$id';
  static const String searchProducts = '$baseUrl/products/search';

  // Cart endpoints
  static const String addToCart = '$baseUrl/cart/add';
  static const String removeFromCart = '$baseUrl/cart/remove';
  static const String getCart = '$baseUrl/cart';
  static const String clearCart = '$baseUrl/cart/clear';
  static const String updateCartItem = '$baseUrl/cart/update';

  // Orders endpoints
  static const String createOrder = '$baseUrl/orders';
  static const String getOrders = '$baseUrl/orders';
  static String getOrderById(String id) => '$baseUrl/orders/$id';
  static String cancelOrder(String id) => '$baseUrl/orders/$id/cancel';
  static String trackOrder(String id) => '$baseUrl/orders/$id/track';

  // Notifications endpoints
  static const String subscribePushNotifications = '$baseUrl/notifications/subscribe';
  static const String getNotifications = '$baseUrl/notifications';
  static String markNotificationAsRead(String id) => '$baseUrl/notifications/$id/read';

  // User endpoints
  static const String getUserProfile = '$baseUrl/user/profile';
  static const String updateUserProfile = '$baseUrl/user/profile';
  static const String getUserAddresses = '$baseUrl/user/addresses';
  static const String addUserAddress = '$baseUrl/user/addresses';
  static String updateUserAddress(String id) => '$baseUrl/user/addresses/$id';
  static String deleteUserAddress(String id) => '$baseUrl/user/addresses/$id';
}
