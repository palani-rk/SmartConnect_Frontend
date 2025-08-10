import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../../../core/websocket/websocket_service.dart';
import '../../../auth/domain/entities/auth_state_entity.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/models/message_model.dart';
import '../../data/services/messaging_service.dart';

part 'messaging_provider.g.dart';

final messagingServiceProvider = Provider<MessagingService>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return MessagingService(dioClient);
});

@riverpod
class ChannelMessages extends _$ChannelMessages {
  StreamSubscription? _webSocketSubscription;

  @override
  FutureOr<List<MessageModel>> build(String channelId) async {
    print('🏗️ ChannelMessages: Building provider for channel: $channelId');
    
    final webSocketService = ref.read(webSocketServiceProvider);
    print('🏗️ ChannelMessages: WebSocket service status: ${webSocketService.currentStatus}');
    
    // Set up WebSocket message listener
    print('🏗️ ChannelMessages: Setting up WebSocket listener for channel: $channelId');
    _setupWebSocketListener(channelId);
    
    // Wait for WebSocket connection and then join channel
    _waitForConnectionAndJoinChannel(channelId);

    // Clean up when provider is disposed
    ref.onDispose(() {
      print('🧹 ChannelMessages: Disposing provider for channel: $channelId');
      _webSocketSubscription?.cancel();
      webSocketService.leaveChannel(channelId);
    });

    print('🏗️ ChannelMessages: Fetching messages from API for channel: $channelId');
    final messagingService = ref.watch(messagingServiceProvider);
    final response = await messagingService.getChannelMessages(channelId: channelId);
    print('✅ ChannelMessages: Received ${response.data.length} messages from API');
    return response.data;
  }

  void _waitForConnectionAndJoinChannel(String channelId) async {
    final webSocketService = ref.read(webSocketServiceProvider);
    
    // If already connected, join immediately
    if (webSocketService.currentStatus == WebSocketConnectionStatus.connected) {
      print('🏗️ ChannelMessages: WebSocket already connected, joining channel immediately');
      webSocketService.joinChannel(channelId);
      return;
    }
    
    // If connecting, wait for connection
    if (webSocketService.currentStatus == WebSocketConnectionStatus.connecting ||
        webSocketService.currentStatus == WebSocketConnectionStatus.reconnecting) {
      print('🏗️ ChannelMessages: WebSocket connecting, waiting for connection...');
      
      // Listen for connection status changes
      final subscription = webSocketService.connectionStatus.listen((status) {
        if (status == WebSocketConnectionStatus.connected) {
          print('🏗️ ChannelMessages: WebSocket connected, now joining channel: $channelId');
          webSocketService.joinChannel(channelId);
        }
      });
      
      // Clean up subscription after 10 seconds to avoid memory leaks
      Future.delayed(const Duration(seconds: 10), () {
        subscription.cancel();
      });
      
      return;
    }
    
    // If disconnected or error, try to connect first
    if (webSocketService.currentStatus == WebSocketConnectionStatus.disconnected ||
        webSocketService.currentStatus == WebSocketConnectionStatus.error) {
      print('🏗️ ChannelMessages: WebSocket not connected, attempting to connect...');
      await webSocketService.connect();
      
      // After connection attempt, join channel if successful
      if (webSocketService.currentStatus == WebSocketConnectionStatus.connected) {
        webSocketService.joinChannel(channelId);
      }
    }
  }

  void _setupWebSocketListener(String channelId) {
    final webSocketService = ref.read(webSocketServiceProvider);
    print('🎧 ChannelMessages: Setting up WebSocket message listener for channel: $channelId');
    
    _webSocketSubscription = webSocketService.messages.listen((event) {
      print('🎧 ChannelMessages: Received WebSocket event: $event');
      final eventType = event['type'] as String;
      final eventData = event['data'] as Map<String, dynamic>;
      print('🎧 ChannelMessages: Event type: $eventType, Event data: $eventData');

      switch (eventType) {
        case 'new_message':
          print('💬 ChannelMessages: Processing new_message event for channel: $channelId');
          _handleNewMessage(eventData, channelId);
          break;
        case 'user_joined':
          print('👋 ChannelMessages: Processing user_joined event for channel: $channelId');
          _handleUserJoined(eventData, channelId);
          break;
        case 'user_left':
          print('👋 ChannelMessages: Processing user_left event for channel: $channelId');
          _handleUserLeft(eventData, channelId);
          break;
        default:
          print('❓ ChannelMessages: Unknown event type: $eventType');
      }
    });
    print('✅ ChannelMessages: WebSocket message listener established for channel: $channelId');
  }

  void _handleNewMessage(Map<String, dynamic> eventData, String channelId) {
    print('💬 ChannelMessages: Handling new message for channel: $channelId');
    final messageChannelId = eventData['channelId'] as String?;
    print('💬 ChannelMessages: Message channel ID: $messageChannelId, Current channel ID: $channelId');
    
    if (messageChannelId != channelId) {
      print('💬 ChannelMessages: Message not for this channel, ignoring');
      return;
    }

    final messageData = eventData['message'] as Map<String, dynamic>;
    print('💬 ChannelMessages: Processing message data: $messageData');
    try {
      final newMessage = MessageModel.fromJson(messageData);
      print('✅ ChannelMessages: Successfully parsed new message: ${newMessage.content}');
      addRealtimeMessage(newMessage);
      print('✅ ChannelMessages: Added real-time message to UI');
    } catch (e) {
      print('❌ ChannelMessages: Failed to parse message data: $e');
    }
  }

  void _handleUserJoined(Map<String, dynamic> eventData, String channelId) {
    final eventChannelId = eventData['channelId'] as String?;
    if (eventChannelId != channelId) return;
    // Handle user joined event if needed
  }

  void _handleUserLeft(Map<String, dynamic> eventData, String channelId) {
    final eventChannelId = eventData['channelId'] as String?;
    if (eventChannelId != channelId) return;
    // Handle user left event if needed
  }

  Future<void> loadMoreMessages({int page = 1, int limit = 20}) async {
    state = const AsyncValue.loading();
    
    try {
      final messagingService = ref.read(messagingServiceProvider);
      final response = await messagingService.getChannelMessages(
        channelId: channelId,
        page: page,
        limit: limit,
      );
      
      if (page == 1) {
        state = AsyncValue.data(response.data);
      } else {
        final currentMessages = state.value ?? [];
        state = AsyncValue.data([...currentMessages, ...response.data]);
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshMessages() async {
    await loadMoreMessages(page: 1);
  }

  void addOptimisticMessage(MessageModel message) {
    final currentMessages = state.value ?? [];
    state = AsyncValue.data([message, ...currentMessages]);
  }

  void addRealtimeMessage(MessageModel message) {
    final currentMessages = state.value ?? [];
    // Check if message already exists (prevent duplicates)
    if (currentMessages.any((msg) => msg.id == message.id)) {
      return;
    }
    state = AsyncValue.data([message, ...currentMessages]);
  }

  void updateMessage(String messageId, MessageModel updatedMessage) {
    final currentMessages = state.value ?? [];
    final updatedMessages = currentMessages.map((msg) {
      return msg.id == messageId ? updatedMessage : msg;
    }).toList();
    state = AsyncValue.data(updatedMessages);
  }
}

@riverpod
class MessageSender extends _$MessageSender {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<void> sendMessage({
    required String channelId,
    required String content,
  }) async {
    if (content.trim().isEmpty) return;

    state = const AsyncValue.loading();

    try {
      final messagingService = ref.read(messagingServiceProvider);
      final authState = ref.read(authNotifierProvider);
      
      UserEntity? currentUser;
      authState.whenOrNull(
        data: (state) {
          if (state is AuthenticatedState) {
            currentUser = state.user;
          }
        },
      );

      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Create optimistic message for immediate UI update
      final optimisticMessage = MessageModel(
        id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
        channelId: channelId,
        userId: currentUser!.id,
        content: content,
        createdAt: DateTime.now(),
        user: MessageUserModel(
          id: currentUser!.id,
          firstName: currentUser!.firstName,
          lastName: currentUser!.lastName,
          email: currentUser!.email,
        ),
      );

      // Add optimistic message immediately
      ref.read(channelMessagesProvider(channelId).notifier)
          .addOptimisticMessage(optimisticMessage);

      // Send message via HTTP API POST
      final sentMessage = await messagingService.sendMessage(
        channelId: channelId,
        content: content,
      );

      // Update the optimistic message with the real message from backend
      ref.read(channelMessagesProvider(channelId).notifier)
          .updateMessage(optimisticMessage.id, sentMessage);

      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      
      // Refresh messages to get correct state
      ref.read(channelMessagesProvider(channelId).notifier).refreshMessages();
    }
  }
}

@riverpod
class MessageInput extends _$MessageInput {
  @override
  String build() {
    return '';
  }

  void updateText(String text) {
    state = text;
  }

  void clear() {
    state = '';
  }
}