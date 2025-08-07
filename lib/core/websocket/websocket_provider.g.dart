// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'websocket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$webSocketServiceHash() => r'36f18718909fb6c1784def9299e9e62c2e9c5fa0';

/// See also [webSocketService].
@ProviderFor(webSocketService)
final webSocketServiceProvider = AutoDisposeProvider<WebSocketService>.internal(
  webSocketService,
  name: r'webSocketServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$webSocketServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WebSocketServiceRef = AutoDisposeProviderRef<WebSocketService>;
String _$webSocketConnectionStatusHash() =>
    r'93c0c822dfdb0a6532bd33de2a22191423e53d6c';

/// See also [webSocketConnectionStatus].
@ProviderFor(webSocketConnectionStatus)
final webSocketConnectionStatusProvider =
    AutoDisposeStreamProvider<WebSocketConnectionStatus>.internal(
      webSocketConnectionStatus,
      name: r'webSocketConnectionStatusProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$webSocketConnectionStatusHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WebSocketConnectionStatusRef =
    AutoDisposeStreamProviderRef<WebSocketConnectionStatus>;
String _$webSocketMessagesHash() => r'423b9a8ec891cb03250e7633d0a8f6ccd698426c';

/// See also [webSocketMessages].
@ProviderFor(webSocketMessages)
final webSocketMessagesProvider =
    AutoDisposeStreamProvider<Map<String, dynamic>>.internal(
      webSocketMessages,
      name: r'webSocketMessagesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$webSocketMessagesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WebSocketMessagesRef =
    AutoDisposeStreamProviderRef<Map<String, dynamic>>;
String _$currentWebSocketStatusHash() =>
    r'24282837a79a6f72fd01ec16950249a3e36a52de';

/// See also [currentWebSocketStatus].
@ProviderFor(currentWebSocketStatus)
final currentWebSocketStatusProvider =
    AutoDisposeProvider<WebSocketConnectionStatus>.internal(
      currentWebSocketStatus,
      name: r'currentWebSocketStatusProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$currentWebSocketStatusHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentWebSocketStatusRef =
    AutoDisposeProviderRef<WebSocketConnectionStatus>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
