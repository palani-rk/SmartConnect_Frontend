// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$channelRemoteDataSourceHash() =>
    r'76ef5cc62e48b97ea506f1c60001ce9fc41dd658';

/// See also [channelRemoteDataSource].
@ProviderFor(channelRemoteDataSource)
final channelRemoteDataSourceProvider =
    AutoDisposeProvider<ChannelRemoteDataSource>.internal(
      channelRemoteDataSource,
      name: r'channelRemoteDataSourceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$channelRemoteDataSourceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ChannelRemoteDataSourceRef =
    AutoDisposeProviderRef<ChannelRemoteDataSource>;
String _$channelRepositoryHash() => r'a6773368e6ac650985b1364eba05c1efed24f7da';

/// See also [channelRepository].
@ProviderFor(channelRepository)
final channelRepositoryProvider =
    AutoDisposeProvider<ChannelRepository>.internal(
      channelRepository,
      name: r'channelRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$channelRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ChannelRepositoryRef = AutoDisposeProviderRef<ChannelRepository>;
String _$getChannelsUseCaseHash() =>
    r'e4390128157e7fc326c48d772161df0b53bcabd9';

/// See also [getChannelsUseCase].
@ProviderFor(getChannelsUseCase)
final getChannelsUseCaseProvider =
    AutoDisposeProvider<GetChannelsUseCase>.internal(
      getChannelsUseCase,
      name: r'getChannelsUseCaseProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$getChannelsUseCaseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetChannelsUseCaseRef = AutoDisposeProviderRef<GetChannelsUseCase>;
String _$getChannelByIdUseCaseHash() =>
    r'9c831db8a770c858683f32636a0399b981716389';

/// See also [getChannelByIdUseCase].
@ProviderFor(getChannelByIdUseCase)
final getChannelByIdUseCaseProvider =
    AutoDisposeProvider<GetChannelByIdUseCase>.internal(
      getChannelByIdUseCase,
      name: r'getChannelByIdUseCaseProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$getChannelByIdUseCaseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetChannelByIdUseCaseRef =
    AutoDisposeProviderRef<GetChannelByIdUseCase>;
String _$channelByIdHash() => r'9087efdc9b04128efba26137c342d685ebce6280';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [channelById].
@ProviderFor(channelById)
const channelByIdProvider = ChannelByIdFamily();

/// See also [channelById].
class ChannelByIdFamily extends Family<AsyncValue<ChannelEntity>> {
  /// See also [channelById].
  const ChannelByIdFamily();

  /// See also [channelById].
  ChannelByIdProvider call(String channelId) {
    return ChannelByIdProvider(channelId);
  }

  @override
  ChannelByIdProvider getProviderOverride(
    covariant ChannelByIdProvider provider,
  ) {
    return call(provider.channelId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'channelByIdProvider';
}

/// See also [channelById].
class ChannelByIdProvider extends AutoDisposeFutureProvider<ChannelEntity> {
  /// See also [channelById].
  ChannelByIdProvider(String channelId)
    : this._internal(
        (ref) => channelById(ref as ChannelByIdRef, channelId),
        from: channelByIdProvider,
        name: r'channelByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$channelByIdHash,
        dependencies: ChannelByIdFamily._dependencies,
        allTransitiveDependencies: ChannelByIdFamily._allTransitiveDependencies,
        channelId: channelId,
      );

  ChannelByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.channelId,
  }) : super.internal();

  final String channelId;

  @override
  Override overrideWith(
    FutureOr<ChannelEntity> Function(ChannelByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ChannelByIdProvider._internal(
        (ref) => create(ref as ChannelByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        channelId: channelId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ChannelEntity> createElement() {
    return _ChannelByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChannelByIdProvider && other.channelId == channelId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, channelId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ChannelByIdRef on AutoDisposeFutureProviderRef<ChannelEntity> {
  /// The parameter `channelId` of this provider.
  String get channelId;
}

class _ChannelByIdProviderElement
    extends AutoDisposeFutureProviderElement<ChannelEntity>
    with ChannelByIdRef {
  _ChannelByIdProviderElement(super.provider);

  @override
  String get channelId => (origin as ChannelByIdProvider).channelId;
}

String _$filteredChannelsHash() => r'5e0ef1eca706f344628e5f48247f08dfcb2b8f13';

/// See also [filteredChannels].
@ProviderFor(filteredChannels)
const filteredChannelsProvider = FilteredChannelsFamily();

/// See also [filteredChannels].
class FilteredChannelsFamily extends Family<List<ChannelEntity>> {
  /// See also [filteredChannels].
  const FilteredChannelsFamily();

  /// See also [filteredChannels].
  FilteredChannelsProvider call(String query) {
    return FilteredChannelsProvider(query);
  }

  @override
  FilteredChannelsProvider getProviderOverride(
    covariant FilteredChannelsProvider provider,
  ) {
    return call(provider.query);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'filteredChannelsProvider';
}

/// See also [filteredChannels].
class FilteredChannelsProvider
    extends AutoDisposeProvider<List<ChannelEntity>> {
  /// See also [filteredChannels].
  FilteredChannelsProvider(String query)
    : this._internal(
        (ref) => filteredChannels(ref as FilteredChannelsRef, query),
        from: filteredChannelsProvider,
        name: r'filteredChannelsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$filteredChannelsHash,
        dependencies: FilteredChannelsFamily._dependencies,
        allTransitiveDependencies:
            FilteredChannelsFamily._allTransitiveDependencies,
        query: query,
      );

  FilteredChannelsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.query,
  }) : super.internal();

  final String query;

  @override
  Override overrideWith(
    List<ChannelEntity> Function(FilteredChannelsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FilteredChannelsProvider._internal(
        (ref) => create(ref as FilteredChannelsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        query: query,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<List<ChannelEntity>> createElement() {
    return _FilteredChannelsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FilteredChannelsProvider && other.query == query;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FilteredChannelsRef on AutoDisposeProviderRef<List<ChannelEntity>> {
  /// The parameter `query` of this provider.
  String get query;
}

class _FilteredChannelsProviderElement
    extends AutoDisposeProviderElement<List<ChannelEntity>>
    with FilteredChannelsRef {
  _FilteredChannelsProviderElement(super.provider);

  @override
  String get query => (origin as FilteredChannelsProvider).query;
}

String _$isChannelsLoadingHash() => r'61bc100588f2a8870b303e61e37baef6cc260696';

/// See also [isChannelsLoading].
@ProviderFor(isChannelsLoading)
final isChannelsLoadingProvider = AutoDisposeProvider<bool>.internal(
  isChannelsLoading,
  name: r'isChannelsLoadingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isChannelsLoadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IsChannelsLoadingRef = AutoDisposeProviderRef<bool>;
String _$channelsErrorHash() => r'517d57f3756bb08d255b743dfa30531c806b907d';

/// See also [channelsError].
@ProviderFor(channelsError)
final channelsErrorProvider = AutoDisposeProvider<String?>.internal(
  channelsError,
  name: r'channelsErrorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$channelsErrorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ChannelsErrorRef = AutoDisposeProviderRef<String?>;
String _$hasMoreChannelsHash() => r'10835e67ac50321eb67301d0609c153a978851d9';

/// See also [hasMoreChannels].
@ProviderFor(hasMoreChannels)
final hasMoreChannelsProvider = AutoDisposeProvider<bool>.internal(
  hasMoreChannels,
  name: r'hasMoreChannelsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$hasMoreChannelsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef HasMoreChannelsRef = AutoDisposeProviderRef<bool>;
String _$totalChannelCountHash() => r'24325fa4bab147a1c45e09418346b7b82895fd9e';

/// See also [totalChannelCount].
@ProviderFor(totalChannelCount)
final totalChannelCountProvider = AutoDisposeProvider<int>.internal(
  totalChannelCount,
  name: r'totalChannelCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$totalChannelCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TotalChannelCountRef = AutoDisposeProviderRef<int>;
String _$channelListNotifierHash() =>
    r'5dacdd64bf61fb995a525a835407c2fe25833578';

/// See also [ChannelListNotifier].
@ProviderFor(ChannelListNotifier)
final channelListNotifierProvider =
    AutoDisposeAsyncNotifierProvider<
      ChannelListNotifier,
      ChannelListEntity
    >.internal(
      ChannelListNotifier.new,
      name: r'channelListNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$channelListNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChannelListNotifier = AutoDisposeAsyncNotifier<ChannelListEntity>;
String _$channelDetailNotifierHash() =>
    r'1d0368552c4adb28b40fd3f0935779916a9105fd';

/// See also [ChannelDetailNotifier].
@ProviderFor(ChannelDetailNotifier)
final channelDetailNotifierProvider =
    AutoDisposeAsyncNotifierProvider<
      ChannelDetailNotifier,
      ChannelEntity?
    >.internal(
      ChannelDetailNotifier.new,
      name: r'channelDetailNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$channelDetailNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChannelDetailNotifier = AutoDisposeAsyncNotifier<ChannelEntity?>;
String _$channelMembersNotifierHash() =>
    r'aca438709b23d10ab6be227336177480423e2d23';

/// See also [ChannelMembersNotifier].
@ProviderFor(ChannelMembersNotifier)
final channelMembersNotifierProvider =
    AutoDisposeAsyncNotifierProvider<
      ChannelMembersNotifier,
      List<ChannelMemberModel>
    >.internal(
      ChannelMembersNotifier.new,
      name: r'channelMembersNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$channelMembersNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChannelMembersNotifier =
    AutoDisposeAsyncNotifier<List<ChannelMemberModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
