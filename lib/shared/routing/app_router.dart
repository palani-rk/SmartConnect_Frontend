import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/channels/presentation/screens/channel_list_screen.dart';
import '../../features/channels/presentation/screens/channel_detail_screen.dart';
import '../../features/messaging/presentation/screens/chat_screen.dart';
import 'route_names.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      
      case RouteNames.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      
      case RouteNames.home:
        return MaterialPageRoute(
          builder: (_) => const ChannelListScreen(),
          settings: settings,
        );
      
      default:
        // Handle chat route with parameter
        if (settings.name != null && settings.name!.contains('/chat')) {
          final parts = settings.name!.split('/');
          if (parts.length >= 4 && parts[1] == 'channels' && parts[3] == 'chat') {
            final channelId = parts[2];
            if (channelId.isNotEmpty) {
              return MaterialPageRoute(
                builder: (_) => ChatScreen(channelId: channelId),
                settings: settings,
              );
            }
          }
        }
        
        // Handle channel detail route with parameter
        if (settings.name != null && settings.name!.startsWith('/channels/')) {
          final channelId = settings.name!.split('/channels/')[1];
          if (channelId.isNotEmpty && !channelId.contains('/')) {
            return MaterialPageRoute(
              builder: (_) => ChannelDetailScreen(channelId: channelId),
              settings: settings,
            );
          }
        }
        
        return MaterialPageRoute(
          builder: (_) => const NotFoundScreen(),
          settings: settings,
        );
    }
  }
}


// 404 screen
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              'Page Not Found',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'The page you are looking for does not exist.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                RouteNames.splash,
                (route) => false,
              ),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}