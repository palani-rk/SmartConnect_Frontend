// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_response_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$questionnaireResponseHash() =>
    r'7461dc8ac68e71171fece69e030e5bbaf13c5c3b';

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

abstract class _$QuestionnaireResponse
    extends BuildlessAutoDisposeAsyncNotifier<QuestionnaireResponseState> {
  late final String channelId;
  late final String assignmentId;

  FutureOr<QuestionnaireResponseState> build({
    required String channelId,
    required String assignmentId,
  });
}

/// Provider for managing user responses
/// Phase 3: Full server integration with async build and state management
///
/// Copied from [QuestionnaireResponse].
@ProviderFor(QuestionnaireResponse)
const questionnaireResponseProvider = QuestionnaireResponseFamily();

/// Provider for managing user responses
/// Phase 3: Full server integration with async build and state management
///
/// Copied from [QuestionnaireResponse].
class QuestionnaireResponseFamily
    extends Family<AsyncValue<QuestionnaireResponseState>> {
  /// Provider for managing user responses
  /// Phase 3: Full server integration with async build and state management
  ///
  /// Copied from [QuestionnaireResponse].
  const QuestionnaireResponseFamily();

  /// Provider for managing user responses
  /// Phase 3: Full server integration with async build and state management
  ///
  /// Copied from [QuestionnaireResponse].
  QuestionnaireResponseProvider call({
    required String channelId,
    required String assignmentId,
  }) {
    return QuestionnaireResponseProvider(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  @override
  QuestionnaireResponseProvider getProviderOverride(
    covariant QuestionnaireResponseProvider provider,
  ) {
    return call(
      channelId: provider.channelId,
      assignmentId: provider.assignmentId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'questionnaireResponseProvider';
}

/// Provider for managing user responses
/// Phase 3: Full server integration with async build and state management
///
/// Copied from [QuestionnaireResponse].
class QuestionnaireResponseProvider
    extends AutoDisposeAsyncNotifierProviderImpl<QuestionnaireResponse,
        QuestionnaireResponseState> {
  /// Provider for managing user responses
  /// Phase 3: Full server integration with async build and state management
  ///
  /// Copied from [QuestionnaireResponse].
  QuestionnaireResponseProvider({
    required String channelId,
    required String assignmentId,
  }) : this._internal(
          () => QuestionnaireResponse()
            ..channelId = channelId
            ..assignmentId = assignmentId,
          from: questionnaireResponseProvider,
          name: r'questionnaireResponseProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$questionnaireResponseHash,
          dependencies: QuestionnaireResponseFamily._dependencies,
          allTransitiveDependencies:
              QuestionnaireResponseFamily._allTransitiveDependencies,
          channelId: channelId,
          assignmentId: assignmentId,
        );

  QuestionnaireResponseProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.channelId,
    required this.assignmentId,
  }) : super.internal();

  final String channelId;
  final String assignmentId;

  @override
  FutureOr<QuestionnaireResponseState> runNotifierBuild(
    covariant QuestionnaireResponse notifier,
  ) {
    return notifier.build(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  @override
  Override overrideWith(QuestionnaireResponse Function() create) {
    return ProviderOverride(
      origin: this,
      override: QuestionnaireResponseProvider._internal(
        () => create()
          ..channelId = channelId
          ..assignmentId = assignmentId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        channelId: channelId,
        assignmentId: assignmentId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<QuestionnaireResponse,
      QuestionnaireResponseState> createElement() {
    return _QuestionnaireResponseProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuestionnaireResponseProvider &&
        other.channelId == channelId &&
        other.assignmentId == assignmentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, channelId.hashCode);
    hash = _SystemHash.combine(hash, assignmentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin QuestionnaireResponseRef
    on AutoDisposeAsyncNotifierProviderRef<QuestionnaireResponseState> {
  /// The parameter `channelId` of this provider.
  String get channelId;

  /// The parameter `assignmentId` of this provider.
  String get assignmentId;
}

class _QuestionnaireResponseProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<QuestionnaireResponse,
        QuestionnaireResponseState> with QuestionnaireResponseRef {
  _QuestionnaireResponseProviderElement(super.provider);

  @override
  String get channelId => (origin as QuestionnaireResponseProvider).channelId;
  @override
  String get assignmentId =>
      (origin as QuestionnaireResponseProvider).assignmentId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
