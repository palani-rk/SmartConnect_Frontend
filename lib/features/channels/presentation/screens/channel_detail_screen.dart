import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/channel_model.dart';
import '../../domain/entities/channel_entity.dart';
import '../providers/channel_provider.dart';

class ChannelDetailScreen extends ConsumerStatefulWidget {
  const ChannelDetailScreen({
    super.key,
    required this.channelId,
  });

  final String channelId;

  @override
  ConsumerState<ChannelDetailScreen> createState() => _ChannelDetailScreenState();
}

class _ChannelDetailScreenState extends ConsumerState<ChannelDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Load channel details and members when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(channelDetailNotifierProvider.notifier).loadChannelDetails(widget.channelId);
      ref.read(channelMembersNotifierProvider.notifier).loadChannelMembers(widget.channelId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final channelDetail = ref.watch(channelDetailNotifierProvider);
    final channelMembers = ref.watch(channelMembersNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: channelDetail.when(
          data: (channel) => Text('# ${channel?.name ?? 'Channel'}'),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Show channel options menu
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Channel options coming soon')),
              );
            },
          ),
        ],
      ),
      body: channelDetail.when(
        data: (channel) {
          if (channel == null) {
            return const Center(
              child: Text('Channel not found'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Channel Header
                _buildChannelHeader(context, channel),
                
                const SizedBox(height: 24),
                
                // Channel Members Section
                _buildMembersSection(context, channelMembers),
                
                const SizedBox(height: 24),
                
                // Channel Actions
                _buildChannelActions(context, channel),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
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
                'Failed to load channel details',
                style: theme.textTheme.titleMedium?.copyWith(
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
                  ref.read(channelDetailNotifierProvider.notifier).loadChannelDetails(widget.channelId);
                  ref.read(channelMembersNotifierProvider.notifier).loadChannelMembers(widget.channelId);
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChannelHeader(BuildContext context, ChannelEntity channel) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.tag,
                    color: colorScheme.primary,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '# ${channel.name}',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (channel.description != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          channel.description!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildInfoChip(
                  context,
                  Icons.people,
                  '${channel.memberCount} members',
                ),
                const SizedBox(width: 12),
                if (channel.lastMessageAt != null)
                  _buildInfoChip(
                    context,
                    Icons.schedule,
                    _formatLastActivity(channel.lastMessageAt!),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, IconData icon, String label) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembersSection(BuildContext context, AsyncValue<List<ChannelMemberModel>> channelMembers) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Members',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                // TODO: Implement add member functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add member feature coming soon')),
                );
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        channelMembers.when(
          data: (members) {
            if (members.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: Text('No members found'),
                  ),
                ),
              );
            }

            return Card(
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: members.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final member = members[index];
                  final userName = '${member.user.firstName} ${member.user.lastName}';
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        userName.isNotEmpty ? userName.substring(0, 1).toUpperCase() : 'U',
                      ),
                    ),
                    title: Text(userName.isNotEmpty ? userName : 'Unknown User'),
                    subtitle: Text(member.user.email),
                    trailing: Chip(
                      label: Text(member.role.name),
                      visualDensity: VisualDensity.compact,
                    ),
                  );
                },
              ),
            );
          },
          loading: () => const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
          error: (error, stackTrace) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Icons.error_outline),
                    const SizedBox(height: 8),
                    Text('Failed to load members: $error'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(channelMembersNotifierProvider.notifier).loadChannelMembers(widget.channelId);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChannelActions(BuildContext context, ChannelEntity channel) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Actions',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.chat),
                title: const Text('Open Chat'),
                subtitle: const Text('Start messaging in this channel'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // TODO: Navigate to chat screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Chat feature coming soon')),
                  );
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notification Settings'),
                subtitle: const Text('Manage channel notifications'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // TODO: Show notification settings
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notification settings coming soon')),
                  );
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('Channel Info'),
                subtitle: const Text('View detailed channel information'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // TODO: Show channel info dialog
                  _showChannelInfoDialog(context, channel);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showChannelInfoDialog(BuildContext context, ChannelEntity channel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('# ${channel.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (channel.description != null) ...[
              const Text('Description:', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(channel.description!),
              const SizedBox(height: 12),
            ],
            const Text('Channel ID:', style: TextStyle(fontWeight: FontWeight.w600)),
            Text(channel.id),
            const SizedBox(height: 8),
            const Text('Members:', style: TextStyle(fontWeight: FontWeight.w600)),
            Text('${channel.memberCount} members'),
            if (channel.lastMessageAt != null) ...[
              const SizedBox(height: 8),
              const Text('Last Activity:', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(_formatLastActivity(channel.lastMessageAt!)),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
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