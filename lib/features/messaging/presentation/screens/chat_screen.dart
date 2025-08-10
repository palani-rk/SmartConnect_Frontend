import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../../../core/websocket/websocket_service.dart';
import '../../../channels/presentation/providers/channel_provider.dart';
import '../providers/messaging_provider.dart';
import '../widgets/message_input.dart' as widgets;
import '../widgets/message_list.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({
    super.key,
    required this.channelId,
  });

  final String channelId;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(channelDetailNotifierProvider.notifier)
          .loadChannelDetails(widget.channelId);
    });
  }

  void _showConnectionError() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Connection lost. Retrying...'),
          action: SnackBarAction(
            label: 'Retry',
            onPressed: () {
              ref.read(webSocketServiceProvider).connect();
            },
          ),
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final channelDetailAsync = ref.watch(channelDetailNotifierProvider);
    final connectionStatus = ref.watch(currentWebSocketStatusProvider);

    // Listen for connection status changes and show error notifications
    ref.listen(currentWebSocketStatusProvider, (previous, next) {
      if (previous != WebSocketConnectionStatus.error && 
          next == WebSocketConnectionStatus.error) {
        _showConnectionError();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: channelDetailAsync.when(
          data: (channel) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '# ${channel?.name ?? 'Channel'}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (channel?.description != null)
                Text(
                  channel!.description!,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        centerTitle: false,
        actions: [
          _buildConnectionStatusIndicator(connectionStatus, colorScheme),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh messages',
            onPressed: () {
              ref.read(channelMessagesProvider(widget.channelId).notifier)
                  .refreshMessages();
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Channel info',
            onPressed: () {
              _showChannelInfo(context);
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'members',
                child: ListTile(
                  leading: Icon(Icons.people),
                  title: Text('View members'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'notifications',
                child: ListTile(
                  leading: Icon(Icons.notifications),
                  title: Text('Notifications'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'search',
                child: ListTile(
                  leading: Icon(Icons.search),
                  title: Text('Search messages'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            onSelected: (value) {
              _handleMenuAction(context, value);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: MessageList(channelId: widget.channelId),
          ),
          widgets.MessageInput(
            channelId: widget.channelId,
            onMessageSent: () {
              // Optional: Add any additional logic when message is sent
            },
          ),
        ],
      ),
    );
  }

  void _showChannelInfo(BuildContext context) {
    final channelDetailAsync = ref.read(channelDetailNotifierProvider);
    
    channelDetailAsync.whenOrNull(
      data: (channel) {
        if (channel == null) return;
        
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (context) => DraggableScrollableSheet(
            initialChildSize: 0.6,
            maxChildSize: 0.9,
            minChildSize: 0.3,
            expand: false,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        children: [
                          Text(
                            '# ${channel.name}',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          if (channel.description != null) ...[
                            Text(
                              channel.description!,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 16),
                          ],
                          _buildInfoRow(
                            context,
                            Icons.people,
                            'Members',
                            '${channel.memberCount} members',
                          ),
                          const SizedBox(height: 8),
                          if (channel.lastMessageAt != null)
                            _buildInfoRow(
                              context,
                              Icons.schedule,
                              'Last Activity',
                              _formatLastActivity(channel.lastMessageAt!),
                            ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                context,
                                '/channel-detail',
                                arguments: channel.id,
                              );
                            },
                            icon: const Icon(Icons.info),
                            label: const Text('View Full Details'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConnectionStatusIndicator(
    WebSocketConnectionStatus connectionStatus,
    ColorScheme colorScheme,
  ) {
    Color statusColor;
    IconData statusIcon;
    String tooltip;

    switch (connectionStatus) {
      case WebSocketConnectionStatus.connected:
        statusColor = Colors.green;
        statusIcon = Icons.circle;
        tooltip = 'Connected - Real-time messaging active';
        break;
      case WebSocketConnectionStatus.connecting:
        statusColor = Colors.orange;
        statusIcon = Icons.sync;
        tooltip = 'Connecting...';
        break;
      case WebSocketConnectionStatus.reconnecting:
        statusColor = Colors.amber;
        statusIcon = Icons.sync;
        tooltip = 'Reconnecting...';
        break;
      case WebSocketConnectionStatus.disconnected:
        statusColor = Colors.grey;
        statusIcon = Icons.circle_outlined;
        tooltip = 'Disconnected - Messages may not update in real-time';
        break;
      case WebSocketConnectionStatus.error:
        statusColor = Colors.red;
        statusIcon = Icons.error_outline;
        tooltip = 'Connection error - Check your internet connection';
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: IconButton(
        onPressed: connectionStatus != WebSocketConnectionStatus.connected
            ? () {
                ref.read(webSocketServiceProvider).connect();
              }
            : null,
        tooltip: tooltip,
        icon: connectionStatus == WebSocketConnectionStatus.connecting ||
                connectionStatus == WebSocketConnectionStatus.reconnecting
            ? SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                ),
              )
            : Icon(
                statusIcon,
                color: statusColor,
                size: 16,
              ),
      ),
    );
  }

  void _handleMenuAction(BuildContext context, String action) {
    switch (action) {
      case 'members':
        Navigator.pushNamed(
          context,
          '/channel-detail',
          arguments: widget.channelId,
        );
        break;
      case 'notifications':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Notification settings coming soon')),
        );
        break;
      case 'search':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Message search coming soon')),
        );
        break;
    }
  }

  String _formatLastActivity(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Active now';
    } else if (difference.inHours < 1) {
      return 'Active ${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return 'Active ${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return 'Active ${difference.inDays}d ago';
    } else {
      return 'Last active on ${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}