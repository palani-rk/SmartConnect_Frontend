// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_input_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$audioRecordingServiceHash() =>
    r'18bdfe2413f29c46b6056b6ddea2924186b12a6f';

/// See also [audioRecordingService].
@ProviderFor(audioRecordingService)
final audioRecordingServiceProvider = Provider<AudioRecordingService>.internal(
  audioRecordingService,
  name: r'audioRecordingServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$audioRecordingServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AudioRecordingServiceRef = ProviderRef<AudioRecordingService>;
String _$speechTranscriptionServiceHash() =>
    r'db173b4c4b4f1d8a1e6e9504b81bd5345bbf39d3';

/// See also [speechTranscriptionService].
@ProviderFor(speechTranscriptionService)
final speechTranscriptionServiceProvider =
    AutoDisposeProvider<SpeechTranscriptionService>.internal(
      speechTranscriptionService,
      name: r'speechTranscriptionServiceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$speechTranscriptionServiceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SpeechTranscriptionServiceRef =
    AutoDisposeProviderRef<SpeechTranscriptionService>;
String _$availableLanguagesHash() =>
    r'84cfa04c8582f91bcf5b349b8c427de37091b8a0';

/// See also [availableLanguages].
@ProviderFor(availableLanguages)
final availableLanguagesProvider =
    AutoDisposeFutureProvider<List<LanguageConfig>>.internal(
      availableLanguages,
      name: r'availableLanguagesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$availableLanguagesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AvailableLanguagesRef =
    AutoDisposeFutureProviderRef<List<LanguageConfig>>;
String _$voiceInputHash() => r'c87e90dd6e22913005d40a2c42c3aba7ef6902d9';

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

abstract class _$VoiceInput
    extends BuildlessAutoDisposeNotifier<VoiceInputState> {
  late final String channelId;

  VoiceInputState build(String channelId);
}

/// See also [VoiceInput].
@ProviderFor(VoiceInput)
const voiceInputProvider = VoiceInputFamily();

/// See also [VoiceInput].
class VoiceInputFamily extends Family<VoiceInputState> {
  /// See also [VoiceInput].
  const VoiceInputFamily();

  /// See also [VoiceInput].
  VoiceInputProvider call(String channelId) {
    return VoiceInputProvider(channelId);
  }

  @override
  VoiceInputProvider getProviderOverride(
    covariant VoiceInputProvider provider,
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
  String? get name => r'voiceInputProvider';
}

/// See also [VoiceInput].
class VoiceInputProvider
    extends AutoDisposeNotifierProviderImpl<VoiceInput, VoiceInputState> {
  /// See also [VoiceInput].
  VoiceInputProvider(String channelId)
    : this._internal(
        () => VoiceInput()..channelId = channelId,
        from: voiceInputProvider,
        name: r'voiceInputProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$voiceInputHash,
        dependencies: VoiceInputFamily._dependencies,
        allTransitiveDependencies: VoiceInputFamily._allTransitiveDependencies,
        channelId: channelId,
      );

  VoiceInputProvider._internal(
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
  VoiceInputState runNotifierBuild(covariant VoiceInput notifier) {
    return notifier.build(channelId);
  }

  @override
  Override overrideWith(VoiceInput Function() create) {
    return ProviderOverride(
      origin: this,
      override: VoiceInputProvider._internal(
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
  AutoDisposeNotifierProviderElement<VoiceInput, VoiceInputState>
  createElement() {
    return _VoiceInputProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is VoiceInputProvider && other.channelId == channelId;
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
mixin VoiceInputRef on AutoDisposeNotifierProviderRef<VoiceInputState> {
  /// The parameter `channelId` of this provider.
  String get channelId;
}

class _VoiceInputProviderElement
    extends AutoDisposeNotifierProviderElement<VoiceInput, VoiceInputState>
    with VoiceInputRef {
  _VoiceInputProviderElement(super.provider);

  @override
  String get channelId => (origin as VoiceInputProvider).channelId;
}

String _$selectedLanguageHash() => r'498f062859dc1822c6cc5da7c0a2e3e6569ec761';

/// See also [SelectedLanguage].
@ProviderFor(SelectedLanguage)
final selectedLanguageProvider =
    AutoDisposeNotifierProvider<SelectedLanguage, String>.internal(
      SelectedLanguage.new,
      name: r'selectedLanguageProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$selectedLanguageHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SelectedLanguage = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
