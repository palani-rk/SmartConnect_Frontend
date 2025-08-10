import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/themes/app_theme.dart';
import 'core/websocket/websocket_provider.dart';
import 'features/auth/domain/entities/auth_state_entity.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/splash_screen.dart';
import 'shared/routing/app_router.dart';
import 'shared/routing/route_names.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<ThemeData>(
      future: AppTheme.getLightTheme(),
      builder: (context, lightThemeSnapshot) {
        return FutureBuilder<ThemeData>(
          future: AppTheme.getDarkTheme(),
          builder: (context, darkThemeSnapshot) {
            return MaterialApp(
              title: 'SmartConnect',
              theme: lightThemeSnapshot.data ?? AppTheme.professionalBlueTheme,
              darkTheme: darkThemeSnapshot.data ?? AppTheme.professionalBlueDarkTheme,
              themeMode: ThemeMode.system,
              onGenerateRoute: AppRouter.generateRoute,
              home: const AuthWrapper(),
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }
}

class AuthWrapper extends ConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    
    // Initialize WebSocket provider (this will trigger auto-connect when authenticated)
    ref.watch(webSocketServiceProvider);

    return authState.when(
      loading: () => const SplashScreen(),
      error: (error, stackTrace) {
        // On error, show login screen
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (error.toString().contains('network') || 
              error.toString().contains('timeout')) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Network error: ${error.toString()}'),
                backgroundColor: Theme.of(context).colorScheme.error,
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'Retry',
                  textColor: Theme.of(context).colorScheme.onError,
                  onPressed: () => ref.invalidate(authNotifierProvider),
                ),
              ),
            );
          }
        });
        return const LoginScreen();
      },
      data: (state) {
        if (state is AuthenticatedState) {
          // User is authenticated, navigate to home
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).pushNamedAndRemoveUntil(
              RouteNames.home,
              (route) => false,
            );
          });
          return const SplashScreen();
        } else {
          // User is not authenticated, show login
          return const LoginScreen();
        }
      },
    );
  }
}