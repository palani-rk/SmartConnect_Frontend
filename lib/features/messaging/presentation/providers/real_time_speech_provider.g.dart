// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'real_time_speech_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$realTimeSpeechServiceHash() =>
    r'b1d185e2dfc5933cb45f851cc90029bcd1b76645';

/// See also [realTimeSpeechService].
@ProviderFor(realTimeSpeechService)
final realTimeSpeechServiceProvider = Provider<RealTimeSpeechService>.internal(
  realTimeSpeechService,
  name: r'realTimeSpeechServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$realTimeSpeechServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RealTimeSpeechServiceRef = ProviderRef<RealTimeSpeechService>;
String _$realTimeSpeechHash() => r'8122449938a9c20dfe4ecc67a08e180116030806';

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

abstract class _$RealTimeSpeech
    extends BuildlessAutoDisposeNotifier<RealTimeSpeechState> {
  late final String channelId;

  RealTimeSpeechState build(String channelId);
}

/// See also [RealTimeSpeech].
@ProviderFor(RealTimeSpeech)
const realTimeSpeechProvider = RealTimeSpeechFamily();

/// See also [RealTimeSpeech].
class RealTimeSpeechFamily extends Family<RealTimeSpeechState> {
  /// See also [RealTimeSpeech].
  const RealTimeSpeechFamily();

  /// See also [RealTimeSpeech].
  RealTimeSpeechProvider call(String channelId) {
    return RealTimeSpeechProvider(channelId);
  }

  @override
  RealTimeSpeechProvider getProviderOverride(
    covariant RealTimeSpeechProvider provider,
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
  String? get name => r'realTimeSpeechProvider';
}

/// See also [RealTimeSpeech].
class RealTimeSpeechProvider
    extends
        AutoDisposeNotifierProviderImpl<RealTimeSpeech, RealTimeSpeechState> {
  /// See also [RealTimeSpeech].
  RealTimeSpeechProvider(String channelId)
    : this._internal(
        () => RealTimeSpeech()..channelId = channelId,
        from: realTimeSpeechProvider,
        name: r'realTimeSpeechProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$realTimeSpeechHash,
        dependencies: RealTimeSpeechFamily._dependencies,
        allTransitiveDependencies:
            RealTimeSpeechFamily._allTransitiveDependencies,
        channelId: channelId,
      );

  RealTimeSpeechProvider._internal(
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
  RealTimeSpeechState runNotifierBuild(covariant RealTimeSpeech notifier) {
    return notifier.build(channelId);
  }

  @override
  Override overrideWith(RealTimeSpeech Function() create) {
    return ProviderOverride(
      origin: this,
      override: RealTimeSpeechProvider._internal(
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
  AutoDisposeNotifierProviderElement<RealTimeSpeech, RealTimeSpeechState>
  createElement() {
    return _RealTimeSpeechProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RealTimeSpeechProvider && other.channelId == channelId;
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
mixin RealTimeSpeechRef on AutoDisposeNotifierProviderRef<RealTimeSpeechState> {
  /// The parameter `channelId` of this provider.
  String get channelId;
}

class _RealTimeSpeechProviderElement
    extends
        AutoDisposeNotifierProviderElement<RealTimeSpeech, RealTimeSpeechState>
    with RealTimeSpeechRef {
  _RealTimeSpeechProviderElement(super.provider);

  @override
  String get channelId => (origin as RealTimeSpeechProvider).channelId;
}

String _$realTimeSpeechLanguageHash() =>
    r'f296e4ad223dbeb2989e6cee24f913b1f7bcf3f9';

/// See also [RealTimeSpeechLanguage].
@ProviderFor(RealTimeSpeechLanguage)
final realTimeSpeechLanguageProvider =
    AutoDisposeNotifierProvider<RealTimeSpeechLanguage, String>.internal(
      RealTimeSpeechLanguage.new,
      name: r'realTimeSpeechLanguageProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$realTimeSpeechLanguageHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RealTimeSpeechLanguage = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
