import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/domain/entities/auth_state_entity.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/models/message_model.dart';
import '../providers/messaging_provider.dart';
import 'message_bubble.dart';

class MessageList extends ConsumerStatefulWidget {
  const MessageList({
    super.key,
    required this.channelId,
  });

  final String channelId;

  @override
  ConsumerState<MessageList> createState() => _MessageListState();
}

class _MessageListState extends ConsumerState<MessageList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(channelMessagesProvider(widget.channelId));
    final authState = ref.watch(authNotifierProvider);

    String? currentUserId;
    authState.whenOrNull(
      data: (state) {
        if (state is AuthenticatedState) {
          currentUserId = state.user.id;
        }
      },
    );

    return messagesAsync.when(
      data: (messages) {
        if (messages.isEmpty) {
          return _buildEmptyState(context);
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                reverse: true,
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  final isFromCurrentUser = message.userId == currentUserId;
                  
                  final previousMessage = index < messages.length - 1 
                      ? messages[index + 1] 
                      : null;
                  
                  final showAvatar = _shouldShowAvatar(
                    message, 
                    previousMessage, 
                    isFromCurrentUser,
                  );

                  final showTimestamp = _shouldShowTimestamp(
                    message, 
                    previousMessage,
                  );

                  return MessageBubble(
                    key: ValueKey(message.id),
                    message: message,
                    isFromCurrentUser: isFromCurrentUser,
                    showAvatar: showAvatar,
                    showTimestamp: showTimestamp,
                  );
                },
              ),
            ),
            _buildScrollToBottomButton(),
          ],
        );
      },
      loading: () => _buildLoadingState(context),
      error: (error, stackTrace) => _buildErrorState(context, error),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 64,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No messages yet',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Be the first to start the conversation!',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading messages...'),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, Object error) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Failed to load messages',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.error,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error.toString(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              ref.read(channelMessagesProvider(widget.channelId).notifier)
                  .refreshMessages();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollToBottomButton() {
    return AnimatedBuilder(
      animation: _scrollController,
      builder: (context, child) {
        final showButton = _scrollController.hasClients && 
            _scrollController.offset > 100;

        return AnimatedSlide(
          duration: const Duration(milliseconds: 200),
          offset: showButton ? Offset.zero : const Offset(0, 2),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: showButton ? 1.0 : 0.0,
            child: Container(
              margin: const EdgeInsets.all(16),
              child: FloatingActionButton.small(
                onPressed: _scrollToBottom,
                child: const Icon(Icons.keyboard_arrow_down),
              ),
            ),
          ),
        );
      },
    );
  }

  bool _shouldShowAvatar(
    MessageModel message,
    MessageModel? previousMessage,
    bool isFromCurrentUser,
  ) {
    if (previousMessage == null) return true;
    
    final timeDifference = message.createdAt.difference(previousMessage.createdAt);
    final isDifferentUser = message.userId != previousMessage.userId;
    final isLongGap = timeDifference.inMinutes > 5;
    
    return isDifferentUser || isLongGap;
  }

  bool _shouldShowTimestamp(
    MessageModel message,
    MessageModel? previousMessage,
  ) {
    if (previousMessage == null) return true;
    
    final timeDifference = message.createdAt.difference(previousMessage.createdAt);
    return timeDifference.inMinutes > 5;
  }
}