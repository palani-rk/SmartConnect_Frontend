import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/channel_provider.dart';
import '../../domain/entities/channel_entity.dart';
import 'channel_list_item.dart';
import 'channel_search_bar.dart';
import 'connection_status_indicator.dart';

class ChannelListWidget extends ConsumerStatefulWidget {
  const ChannelListWidget({
    super.key,
    this.onChannelTap,
    this.showSearch = true,
  });

  final Function(ChannelEntity channel)? onChannelTap;
  final bool showSearch;

  @override
  ConsumerState<ChannelListWidget> createState() => _ChannelListWidgetState();
}

class _ChannelListWidgetState extends ConsumerState<ChannelListWidget> {
  final ScrollController _scrollController = ScrollController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more channels when near the bottom
      ref.read(channelListNotifierProvider.notifier).loadMoreChannels();
    }
  }

  @override
  Widget build(BuildContext context) {
    final channelList = ref.watch(channelListNotifierProvider);
    final filteredChannels = ref.watch(filteredChannelsProvider(_searchQuery));
    final hasMoreChannels = ref.watch(hasMoreChannelsProvider);

    return Column(
      children: [
        if (widget.showSearch)
          ChannelSearchBar(
            onSearchChanged: (query) {
              setState(() {
                _searchQuery = query;
              });
            },
          ),
        
        const ConnectionStatusIndicator(),
        
        Expanded(
          child: channelList.when(
            data: (channels) {
              final displayChannels = _searchQuery.isEmpty 
                  ? channels.data 
                  : filteredChannels;

              if (displayChannels.isEmpty) {
                return _buildEmptyState(
                  _searchQuery.isEmpty 
                      ? 'No channels found' 
                      : 'No channels match your search',
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  await ref.read(channelListNotifierProvider.notifier).refreshChannels();
                },
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: displayChannels.length + (hasMoreChannels && _searchQuery.isEmpty ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= displayChannels.length) {
                      // Loading indicator for pagination
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    final channel = displayChannels[index];
                    return ChannelListItem(
                      channel: channel,
                      onTap: () => widget.onChannelTap?.call(channel),
                    );
                  },
                ),
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stackTrace) => _buildErrorState(error.toString()),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.forum_outlined,
            size: 64,
            color: colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (_searchQuery.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Join or create channels to start collaborating',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState(String errorMessage) {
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
            'Failed to load channels',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.error,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            errorMessage,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              ref.read(channelListNotifierProvider.notifier).refreshChannels();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}