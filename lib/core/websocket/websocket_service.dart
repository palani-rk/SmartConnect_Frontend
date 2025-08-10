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
    print('🔌 WebSocket: Attempting to connect...');
    if (_socket != null && _socket!.connected) {
      print('🔌 WebSocket: Already connected, skipping');
      return;
    }

    try {
      _updateStatus(WebSocketConnectionStatus.connecting);
      print('🔌 WebSocket: Status updated to connecting');

      final accessToken = await storageService.getAccessToken();
      if (accessToken == null) {
        print('❌ WebSocket: No access token found');
        _updateStatus(WebSocketConnectionStatus.error);
        return;
      }

      final websocketUrl = '${ApiConstants.baseUrl}/channels';
      print('🔌 WebSocket: Access token found, creating socket connection to $websocketUrl');
      _socket = io.io(
        websocketUrl,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'token': accessToken})
            .enableReconnection()
            .setReconnectionAttempts(5)
            .setReconnectionDelay(2000)
            .build(),
      );

      _setupEventHandlers();
      print('🔌 WebSocket: Event handlers set up, initiating connection...');
      _socket!.connect();
    } catch (e) {
      print('❌ WebSocket: Connection failed with error: $e');
      _updateStatus(WebSocketConnectionStatus.error);
    }
  }

  void _setupEventHandlers() {
    if (_socket == null) return;

    _socket!.onConnect((_) {
      print('✅ WebSocket: Successfully connected!');
      _updateStatus(WebSocketConnectionStatus.connected);
    });

    _socket!.onDisconnect((_) {
      print('🔌 WebSocket: Disconnected');
      _updateStatus(WebSocketConnectionStatus.disconnected);
    });

    _socket!.onReconnect((_) {
      print('🔄 WebSocket: Reconnected');
      _updateStatus(WebSocketConnectionStatus.connected);
    });

    _socket!.onReconnecting((_) {
      print('🔄 WebSocket: Reconnecting...');
      _updateStatus(WebSocketConnectionStatus.reconnecting);
    });

    _socket!.onError((error) {
      print('❌ WebSocket: Error occurred: $error');
      _updateStatus(WebSocketConnectionStatus.error);
    });

    // WebSocket events based on backend DTOs
    _socket!.on('newMessage', (data) {
      print('📨 WebSocket: Received newMessage event');
      print('📨 WebSocket: Raw data: $data');
      try {
        final Map<String, dynamic> eventData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        print('📨 WebSocket: Parsed event data: $eventData');
        _messageController.add({
          'type': 'new_message',
          'data': eventData,
        });
        print('✅ WebSocket: newMessage event processed and added to stream');
      } catch (e) {
        print('❌ WebSocket: Failed to parse newMessage event: $e');
      }
    });

    _socket!.on('userJoined', (data) {
      print('👋 WebSocket: Received userJoined event: $data');
      try {
        final Map<String, dynamic> eventData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'user_joined',
          'data': eventData,
        });
      } catch (e) {
        print('❌ WebSocket: Failed to parse userJoined event: $e');
      }
    });

    _socket!.on('userLeft', (data) {
      print('👋 WebSocket: Received userLeft event: $data');
      try {
        final Map<String, dynamic> eventData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'user_left',
          'data': eventData,
        });
      } catch (e) {
        print('❌ WebSocket: Failed to parse userLeft event: $e');
      }
    });

    _socket!.on('channelUpdated', (data) {
      print('🔄 WebSocket: Received channelUpdated event: $data');
      try {
        final Map<String, dynamic> eventData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'channel_updated',
          'data': eventData,
        });
      } catch (e) {
        print('❌ WebSocket: Failed to parse channelUpdated event: $e');
      }
    });

    // Listen for join/leave confirmations
    _socket!.on('joinedChannel', (data) {
      print('✅ WebSocket: Successfully joined channel: $data');
    });

    _socket!.on('leftChannel', (data) {
      print('✅ WebSocket: Successfully left channel: $data');
    });

    // Handle success/error responses
    _socket!.on('success', (data) {
      try {
        final Map<String, dynamic> successData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'success',
          'data': successData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });

    _socket!.on('error', (data) {
      try {
        final Map<String, dynamic> errorData = data is String
            ? json.decode(data) as Map<String, dynamic>
            : data as Map<String, dynamic>;
        _messageController.add({
          'type': 'error',
          'data': errorData,
        });
      } catch (e) {
        // Handle parsing errors
      }
    });
  }

  void joinChannel(String channelId) {
    print('📢 WebSocket: Attempting to join channel: $channelId');
    if (_socket != null && _socket!.connected) {
      _socket!.emit('joinChannel', {'channelId': channelId});
      print('✅ WebSocket: Join channel event sent for: $channelId');
    } else {
      print('❌ WebSocket: Cannot join channel $channelId - socket not connected (status: $_currentStatus)');
    }
  }

  void leaveChannel(String channelId) {
    print('📢 WebSocket: Leaving channel: $channelId');
    if (_socket != null && _socket!.connected) {
      _socket!.emit('leaveChannel', {'channelId': channelId});
      print('✅ WebSocket: Leave channel event sent for: $channelId');
    } else {
      print('⚠️ WebSocket: Cannot leave channel $channelId - socket not connected');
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