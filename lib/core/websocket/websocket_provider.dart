import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import 'websocket_service.dart';

part 'websocket_provider.g.dart';

@riverpod
WebSocketService webSocketService(WebSocketServiceRef ref) {
  final service = WebSocketService(
    storageService: ref.read(secureStorageServiceProvider),
  );

  // Auto-connect when user is authenticated
  ref.listen(isAuthenticatedProvider, (previous, next) {
    if (next) {
      service.connect();
    } else {
      service.disconnect();
    }
  });

  ref.onDispose(() {
    service.dispose();
  });

  return service;
}

@riverpod
Stream<WebSocketConnectionStatus> webSocketConnectionStatus(
  WebSocketConnectionStatusRef ref,
) {
  final service = ref.watch(webSocketServiceProvider);
  return service.connectionStatus;
}

@riverpod
Stream<Map<String, dynamic>> webSocketMessages(WebSocketMessagesRef ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.messages;
}

@riverpod
WebSocketConnectionStatus currentWebSocketStatus(CurrentWebSocketStatusRef ref) {
  final service = ref.watch(webSocketServiceProvider);
  return service.currentStatus;
}