import 'dart:async';
import 'dart:convert';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../storage/secure_storage_service.dart';
import '../constants/api_constants.dart';

enum WebSocketConnectionStatus {
  disconnected,
  connecting,
  connected,
  reconnecting,
  error,
}

class WebSocketService {
  WebSocketService({required this.storageService});

  final SecureStorageService storageService;
  io.Socket? _socket;

  final StreamController<WebSocketConnectionStatus> _connectionStatusController =
      StreamController<WebSocketConnectionStatus>.broadcast();
  final StreamController<Map<String, dynamic>> _messageController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<WebSocketConnectionStatus> get connectionStatus =>
      _connectionStatusController.stream;
  Stream<Map<String, dynamic>> get messages => _messageController.stream;

  WebSocketConnectionStatus _currentStatus = WebSocketConnectionStatus.disconnected;
  WebSocketConnectionStatus get currentStatus => _currentStatus;

  void _updateStatus(WebSocketConnectionStatus status) {
    _currentStatus = status;
    _connectionStatusController.add(status);
  }

  Future<void> connect() async {
    if (_socket != null && _socket!.connected) {
      return;
    }

    try {
      _updateStatus(WebSocketConnectionStatus.connecting);

      final accessToken = await storageService.getAccessToken();
      if (accessToken == null) {
        _updateStatus(WebSocketConnectionStatus.error);
        return;
      }

      _socket = io.io(
        ApiConstants.baseUrl,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'token': accessToken})
            .enableReconnection()
            .setReconnectionAttempts(5)
            .setReconnectionDelay(2000)
            .build(),
      );

      _setupEventHandlers();
      _socket!.connect();
    } catch (e) {
      _updateStatus(WebSocketConnectionStatus.error);
    }
  }

  void _setupEventHandlers() {
    if (_socket == null) return;

    _socket!.onConnect((_) {
      _updateStatus(WebSocketConnectionStatus.connected);
    });

    _socket!.onDisconnect((_) {
      _updateStatus(WebSocketConnectionStatus.disconnected);
    });

    _socket!.onReconnect((_) {
      _updateStatus(WebSocketConnectionStatus.connected);
    });

    _socket!.onReconnecting((_) {
      _updateStatus(WebSocketConnectionStatus.reconnecting);
    });

    _socket!.onError((error) {
      _updateStatus(WebSocketConnectionStatus.error);
    });

    // Message events
    _socket!.on('message', (data) {
      try {
        final Map<String, dynamic> messageData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'message',
          'data': messageData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });

    // Channel events
    _socket!.on('channel_updated', (data) {
      try {
        final Map<String, dynamic> channelData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'channel_updated',
          'data': channelData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });

    // Typing events
    _socket!.on('typing_start', (data) {
      try {
        final Map<String, dynamic> typingData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'typing_start',
          'data': typingData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });

    _socket!.on('typing_stop', (data) {
      try {
        final Map<String, dynamic> typingData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'typing_stop',
          'data': typingData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });
  }

  void joinChannel(String channelId) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit('join_channel', channelId);
    }
  }

  void leaveChannel(String channelId) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit('leave_channel', channelId);
    }
  }

  void sendMessage({
    required String channelId,
    required String content,
  }) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit('send_message', {
        'channelId': channelId,
        'content': content,
      });
    }
  }

  void startTyping(String channelId) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit('typing_start', channelId);
    }
  }

  void stopTyping(String channelId) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit('typing_stop', channelId);
    }
  }

  void disconnect() {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    _updateStatus(WebSocketConnectionStatus.disconnected);
  }

  void dispose() {
    disconnect();
    _connectionStatusController.close();
    _messageController.close();
  }
}