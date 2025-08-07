import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../../../core/websocket/websocket_service.dart';

class ConnectionStatusIndicator extends ConsumerWidget {
  const ConnectionStatusIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionStatus = ref.watch(currentWebSocketStatusProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return StreamBuilder<WebSocketConnectionStatus>(
      stream: ref.read(webSocketServiceProvider).connectionStatus,
      initialData: connectionStatus,
      builder: (context, snapshot) {
        final status = snapshot.data ?? WebSocketConnectionStatus.disconnected;
        
        final (icon, color, label) = switch (status) {
          WebSocketConnectionStatus.connected => (
              Icons.wifi,
              colorScheme.primary,
              'Connected'
            ),
          WebSocketConnectionStatus.connecting ||
          WebSocketConnectionStatus.reconnecting => (
              Icons.wifi_protected_setup,
              colorScheme.secondary,
              'Connecting...'
            ),
          WebSocketConnectionStatus.disconnected => (
              Icons.wifi_off,
              colorScheme.outline,
              'Offline'
            ),
          WebSocketConnectionStatus.error => (
              Icons.error_outline,
              colorScheme.error,
              'Connection Error'
            ),
        };

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: color,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}