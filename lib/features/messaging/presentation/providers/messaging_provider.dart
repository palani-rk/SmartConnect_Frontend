import 'package:riverpod_annotation/riverpod_annotation.dart';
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
  @override
  FutureOr<List<MessageModel>> build(String channelId) async {
    final messagingService = ref.watch(messagingServiceProvider);
    final response = await messagingService.getChannelMessages(channelId: channelId);
    return response.data;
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

      ref.read(channelMessagesProvider(channelId).notifier)
          .addOptimisticMessage(optimisticMessage);

      final sentMessage = await messagingService.sendMessage(
        channelId: channelId,
        content: content,
      );

      ref.read(channelMessagesProvider(channelId).notifier)
          .updateMessage(optimisticMessage.id, sentMessage);

      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      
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