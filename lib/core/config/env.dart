class Env {
  static const String baseUrl = 'https://api.example.com';
  static const String apiKey = 'your_api_key_here';
  static const String fcmSenderId = 'your_fcm_sender_id';
  
  // Timeouts
  static const int connectTimeout = 10000; // 10 seconds
  static const int receiveTimeout = 10000; // 10 seconds
  
  // Features flags
  static const bool enableLogging = true;
  static const bool enableAnalytics = true;
}
