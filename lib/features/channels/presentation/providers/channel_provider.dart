import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../data/datasources/channel_remote_datasource.dart';
import '../../data/models/channel_model.dart';
import '../../data/repositories/channel_repository_impl.dart';
import '../../domain/entities/channel_entity.dart';
import '../../domain/repositories/channel_repository.dart';
import '../../domain/usecases/get_channels_usecase.dart';
import '../../domain/usecases/get_channel_by_id_usecase.dart';

part 'channel_provider.g.dart';

// Data source providers
@riverpod
ChannelRemoteDataSource channelRemoteDataSource(ChannelRemoteDataSourceRef ref) {
  return ChannelRemoteDataSourceImpl(
    dioClient: ref.read(dioClientProvider),
  );
}

// Repository provider
@riverpod
ChannelRepository channelRepository(ChannelRepositoryRef ref) {
  return ChannelRepositoryImpl(
    remoteDataSource: ref.read(channelRemoteDataSourceProvider),
  );
}

// Use case providers
@riverpod
GetChannelsUseCase getChannelsUseCase(GetChannelsUseCaseRef ref) {
  return GetChannelsUseCase(repository: ref.read(channelRepositoryProvider));
}

@riverpod
GetChannelByIdUseCase getChannelByIdUseCase(GetChannelByIdUseCaseRef ref) {
  return GetChannelByIdUseCase(repository: ref.read(channelRepositoryProvider));
}

// Channel list state notifier
@riverpod
class ChannelListNotifier extends _$ChannelListNotifier {
  @override
  Future<ChannelListEntity> build() async {
    // Listen to WebSocket messages for real-time updates
    final webSocketService = ref.watch(webSocketServiceProvider);
    webSocketService.messages.listen((message) {
      _handleWebSocketMessage(message);
    });

    // Load initial channels when the provider is first accessed
    return _loadChannels(page: 1);
  }

  void _handleWebSocketMessage(Map<String, dynamic> message) {
    final type = message['type'] as String?;
    final data = message['data'] as Map<String, dynamic>?;

    if (type == null || data == null) return;

    switch (type) {
      case 'channel_updated':
        _handleChannelUpdate(data);
        break;
      case 'message':
        _handleNewMessage(data);
        break;
    }
  }

  void _handleChannelUpdate(Map<String, dynamic> data) {
    final currentState = state.value;
    if (currentState == null) return;

    try {
      // Parse the updated channel data
      final updatedChannel = ChannelEntity(
        id: data['channelId'] as String,
        name: data['name'] as String? ?? '',
        organizationId: data['organizationId'] as String? ?? '',
        createdBy: data['createdBy'] as String? ?? '',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        description: data['description'] as String?,
        lastMessage: data['lastMessage'] as String?,
        lastMessageAt: data['lastMessageAt'] != null
            ? DateTime.parse(data['lastMessageAt'] as String)
            : null,
        unreadCount: (data['unreadCount'] as num?)?.toInt() ?? 0,
        memberCount: (data['memberCount'] as num?)?.toInt() ?? 0,
      );

      // Update the channel in the list
      final updatedChannels = currentState.data.map((channel) {
        return channel.id == updatedChannel.id ? updatedChannel : channel;
      }).toList();

      final updatedChannelList = ChannelListEntity(
        data: updatedChannels,
        total: currentState.total,
        page: currentState.page,
        limit: currentState.limit,
        totalPages: currentState.totalPages,
      );

      state = AsyncValue.data(updatedChannelList);
    } catch (e) {
      // Handle parsing errors silently
    }
  }

  void _handleNewMessage(Map<String, dynamic> data) {
    final currentState = state.value;
    if (currentState == null) return;

    try {
      final channelId = data['channelId'] as String?;
      final content = data['content'] as String?;
      final createdAt = data['createdAt'] as String?;

      if (channelId == null) return;

      // Update the channel's last message and unread count
      final updatedChannels = currentState.data.map((channel) {
        if (channel.id == channelId) {
          return ChannelEntity(
            id: channel.id,
            name: channel.name,
            organizationId: channel.organizationId,
            createdBy: channel.createdBy,
            createdAt: channel.createdAt,
            updatedAt: channel.updatedAt,
            description: channel.description,
            status: channel.status,
            lastMessage: content ?? channel.lastMessage,
            lastMessageAt: createdAt != null 
                ? DateTime.parse(createdAt)
                : channel.lastMessageAt,
            unreadCount: channel.unreadCount + 1,
            memberCount: channel.memberCount,
            members: channel.members,
          );
        }
        return channel;
      }).toList();

      // Sort channels by last message time
      updatedChannels.sort((a, b) {
        final aTime = a.lastMessageAt ?? a.updatedAt;
        final bTime = b.lastMessageAt ?? b.updatedAt;
        return bTime.compareTo(aTime);
      });

      final updatedChannelList = ChannelListEntity(
        data: updatedChannels,
        total: currentState.total,
        page: currentState.page,
        limit: currentState.limit,
        totalPages: currentState.totalPages,
      );

      state = AsyncValue.data(updatedChannelList);
    } catch (e) {
      // Handle parsing errors silently
    }
  }

  Future<ChannelListEntity> _loadChannels({
    required int page,
    int limit = 10,
  }) async {
    final useCase = ref.read(getChannelsUseCaseProvider);
    final result = await useCase.call(page: page, limit: limit);

    return result.fold(
      (failure) => throw failure,
      (channelList) => channelList,
    );
  }

  Future<void> refreshChannels() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _loadChannels(page: 1));
  }

  Future<void> loadMoreChannels() async {
    final currentState = state.value;
    if (currentState == null || !currentState.hasMorePages) return;

    final nextPage = currentState.page + 1;
    
    try {
      final newChannelList = await _loadChannels(page: nextPage);
      
      // Merge the new channels with existing ones
      final updatedChannelList = ChannelListEntity(
        data: [...currentState.data, ...newChannelList.data],
        total: newChannelList.total,
        page: newChannelList.page,
        limit: newChannelList.limit,
        totalPages: newChannelList.totalPages,
      );

      state = AsyncValue.data(updatedChannelList);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void clearError() {
    if (state.hasError) {
      state = const AsyncLoading();
      refreshChannels();
    }
  }
}

// Individual channel provider
@riverpod
Future<ChannelEntity> channelById(ChannelByIdRef ref, String channelId) async {
  final useCase = ref.read(getChannelByIdUseCaseProvider);
  final result = await useCase.call(channelId);

  return result.fold(
    (failure) => throw failure,
    (channel) => channel,
  );
}

// Search functionality
@riverpod
List<ChannelEntity> filteredChannels(FilteredChannelsRef ref, String query) {
  final channelList = ref.watch(channelListNotifierProvider);
  
  return channelList.when(
    data: (channels) {
      if (query.isEmpty) return channels.data;
      
      return channels.data.where((channel) {
        return channel.name.toLowerCase().contains(query.toLowerCase()) ||
               (channel.description?.toLowerCase().contains(query.toLowerCase()) ?? false);
      }).toList();
    },
    loading: () => [],
    error: (_, __) => [],
  );
}

// Convenience providers for UI
@riverpod
bool isChannelsLoading(IsChannelsLoadingRef ref) {
  final channelList = ref.watch(channelListNotifierProvider);
  return channelList.isLoading;
}

@riverpod
String? channelsError(ChannelsErrorRef ref) {
  final channelList = ref.watch(channelListNotifierProvider);
  return channelList.maybeWhen(
    error: (error, stackTrace) => error.toString(),
    orElse: () => null,
  );
}

@riverpod
bool hasMoreChannels(HasMoreChannelsRef ref) {
  final channelList = ref.watch(channelListNotifierProvider);
  return channelList.maybeWhen(
    data: (channels) => channels.hasMorePages,
    orElse: () => false,
  );
}

@riverpod
int totalChannelCount(TotalChannelCountRef ref) {
  final channelList = ref.watch(channelListNotifierProvider);
  return channelList.maybeWhen(
    data: (channels) => channels.total,
    orElse: () => 0,
  );
}

// Channel detail notifier
@riverpod
class ChannelDetailNotifier extends _$ChannelDetailNotifier {
  @override
  Future<ChannelEntity?> build() async {
    return null;
  }

  Future<void> loadChannelDetails(String channelId) async {
    state = const AsyncLoading();
    final useCase = ref.read(getChannelByIdUseCaseProvider);
    final result = await useCase.call(channelId);

    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (channel) => AsyncValue.data(channel),
    );
  }
}

// Channel members notifier
@riverpod
class ChannelMembersNotifier extends _$ChannelMembersNotifier {
  @override
  Future<List<ChannelMemberModel>> build() async {
    return [];
  }

  Future<void> loadChannelMembers(String channelId) async {
    state = const AsyncLoading();
    try {
      final dataSource = ref.read(channelRemoteDataSourceProvider);
      final members = await dataSource.getChannelMembers(channelId);
      state = AsyncValue.data(members);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}