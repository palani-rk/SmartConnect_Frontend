abstract class RouteNames {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String channels = '/channels';
  static const String channelDetail = '/channels/:channelId';
  static const String chat = '/channels/:channelId/chat';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Helper method to generate channel detail route
  static String channelDetailRoute(String channelId) => '/channels/$channelId';
  
  // Helper method to generate chat route
  static String chatRoute(String channelId) => '/channels/$channelId/chat';
}