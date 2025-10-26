// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_navigation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$questionnaireNavigationHash() =>
    r'b2b01caba207c784e39a9a20f0492d5ea9d1002a';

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

abstract class _$QuestionnaireNavigation
    extends BuildlessAutoDisposeNotifier<QuestionnaireNavigationState> {
  late final String assignmentId;

  QuestionnaireNavigationState build({
    required String assignmentId,
  });
}

/// Provider for tracking current question, section, and navigation history
///
/// Copied from [QuestionnaireNavigation].
@ProviderFor(QuestionnaireNavigation)
const questionnaireNavigationProvider = QuestionnaireNavigationFamily();

/// Provider for tracking current question, section, and navigation history
///
/// Copied from [QuestionnaireNavigation].
class QuestionnaireNavigationFamily
    extends Family<QuestionnaireNavigationState> {
  /// Provider for tracking current question, section, and navigation history
  ///
  /// Copied from [QuestionnaireNavigation].
  const QuestionnaireNavigationFamily();

  /// Provider for tracking current question, section, and navigation history
  ///
  /// Copied from [QuestionnaireNavigation].
  QuestionnaireNavigationProvider call({
    required String assignmentId,
  }) {
    return QuestionnaireNavigationProvider(
      assignmentId: assignmentId,
    );
  }

  @override
  QuestionnaireNavigationProvider getProviderOverride(
    covariant QuestionnaireNavigationProvider provider,
  ) {
    return call(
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
  String? get name => r'questionnaireNavigationProvider';
}

/// Provider for tracking current question, section, and navigation history
///
/// Copied from [QuestionnaireNavigation].
class QuestionnaireNavigationProvider extends AutoDisposeNotifierProviderImpl<
    QuestionnaireNavigation, QuestionnaireNavigationState> {
  /// Provider for tracking current question, section, and navigation history
  ///
  /// Copied from [QuestionnaireNavigation].
  QuestionnaireNavigationProvider({
    required String assignmentId,
  }) : this._internal(
          () => QuestionnaireNavigation()..assignmentId = assignmentId,
          from: questionnaireNavigationProvider,
          name: r'questionnaireNavigationProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$questionnaireNavigationHash,
          dependencies: QuestionnaireNavigationFamily._dependencies,
          allTransitiveDependencies:
              QuestionnaireNavigationFamily._allTransitiveDependencies,
          assignmentId: assignmentId,
        );

  QuestionnaireNavigationProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.assignmentId,
  }) : super.internal();

  final String assignmentId;

  @override
  QuestionnaireNavigationState runNotifierBuild(
    covariant QuestionnaireNavigation notifier,
  ) {
    return notifier.build(
      assignmentId: assignmentId,
    );
  }

  @override
  Override overrideWith(QuestionnaireNavigation Function() create) {
    return ProviderOverride(
      origin: this,
      override: QuestionnaireNavigationProvider._internal(
        () => create()..assignmentId = assignmentId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        assignmentId: assignmentId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<QuestionnaireNavigation,
      QuestionnaireNavigationState> createElement() {
    return _QuestionnaireNavigationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuestionnaireNavigationProvider &&
        other.assignmentId == assignmentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, assignmentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin QuestionnaireNavigationRef
    on AutoDisposeNotifierProviderRef<QuestionnaireNavigationState> {
  /// The parameter `assignmentId` of this provider.
  String get assignmentId;
}

class _QuestionnaireNavigationProviderElement
    extends AutoDisposeNotifierProviderElement<QuestionnaireNavigation,
        QuestionnaireNavigationState> with QuestionnaireNavigationRef {
  _QuestionnaireNavigationProviderElement(super.provider);

  @override
  String get assignmentId =>
      (origin as QuestionnaireNavigationProvider).assignmentId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
