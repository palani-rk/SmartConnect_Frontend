abstract class ApiConstants {
  static const String baseUrl = 'http://192.168.1.7:3000';
  
  // Auth endpoints
  static const String login = '/api/auth/login';
  static const String refresh = '/api/auth/refresh';
  static const String logout = '/api/auth/logout';
  static const String me = '/api/auth/me';
  
  // Organization endpoints
  static const String organizations = '/api/organizations';
  
  // User endpoints
  static const String users = '/api/users';
  
  // Channel endpoints
  static const String channels = '/api/channels';
  
  // Headers
  static const String authorization = 'Authorization';
  static const String contentType = 'Content-Type';
  static const String applicationJson = 'application/json';
  
  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds
}