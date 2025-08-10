// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messaging_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$channelMessagesHash() => r'8326ce51ebdc24d16ef0d50663b3893adeb075d3';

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

abstract class _$ChannelMessages
    extends BuildlessAutoDisposeAsyncNotifier<List<MessageModel>> {
  late final String channelId;

  FutureOr<List<MessageModel>> build(String channelId);
}

/// See also [ChannelMessages].
@ProviderFor(ChannelMessages)
const channelMessagesProvider = ChannelMessagesFamily();

/// See also [ChannelMessages].
class ChannelMessagesFamily extends Family<AsyncValue<List<MessageModel>>> {
  /// See also [ChannelMessages].
  const ChannelMessagesFamily();

  /// See also [ChannelMessages].
  ChannelMessagesProvider call(String channelId) {
    return ChannelMessagesProvider(channelId);
  }

  @override
  ChannelMessagesProvider getProviderOverride(
    covariant ChannelMessagesProvider provider,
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
  String? get name => r'channelMessagesProvider';
}

/// See also [ChannelMessages].
class ChannelMessagesProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          ChannelMessages,
          List<MessageModel>
        > {
  /// See also [ChannelMessages].
  ChannelMessagesProvider(String channelId)
    : this._internal(
        () => ChannelMessages()..channelId = channelId,
        from: channelMessagesProvider,
        name: r'channelMessagesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$channelMessagesHash,
        dependencies: ChannelMessagesFamily._dependencies,
        allTransitiveDependencies:
            ChannelMessagesFamily._allTransitiveDependencies,
        channelId: channelId,
      );

  ChannelMessagesProvider._internal(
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
  FutureOr<List<MessageModel>> runNotifierBuild(
    covariant ChannelMessages notifier,
  ) {
    return notifier.build(channelId);
  }

  @override
  Override overrideWith(ChannelMessages Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChannelMessagesProvider._internal(
        () => create()..channelId = channelId,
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
  AutoDisposeAsyncNotifierProviderElement<ChannelMessages, List<MessageModel>>
  createElement() {
    return _ChannelMessagesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChannelMessagesProvider && other.channelId == channelId;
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
mixin ChannelMessagesRef
    on AutoDisposeAsyncNotifierProviderRef<List<MessageModel>> {
  /// The parameter `channelId` of this provider.
  String get channelId;
}

class _ChannelMessagesProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          ChannelMessages,
          List<MessageModel>
        >
    with ChannelMessagesRef {
  _ChannelMessagesProviderElement(super.provider);

  @override
  String get channelId => (origin as ChannelMessagesProvider).channelId;
}

String _$messageSenderHash() => r'e39886f2bd5ac464f8b11a26006eecaccb5da2d6';

/// See also [MessageSender].
@ProviderFor(MessageSender)
final messageSenderProvider =
    AutoDisposeAsyncNotifierProvider<MessageSender, void>.internal(
      MessageSender.new,
      name: r'messageSenderProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$messageSenderHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MessageSender = AutoDisposeAsyncNotifier<void>;
String _$messageInputHash() => r'61363f2c6088b84818194c37e121e993aae57bee';

/// See also [MessageInput].
@ProviderFor(MessageInput)
final messageInputProvider =
    AutoDisposeNotifierProvider<MessageInput, String>.internal(
      MessageInput.new,
      name: r'messageInputProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$messageInputHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MessageInput = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
