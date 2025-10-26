// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$questionnaireServiceHash() =>
    r'1fd8ff9ecacfa04a204ecf283716497bbfde6d37';

/// Provider for QuestionnaireService instance
///
/// Copied from [questionnaireService].
@ProviderFor(questionnaireService)
final questionnaireServiceProvider =
    AutoDisposeProvider<QuestionnaireService>.internal(
  questionnaireService,
  name: r'questionnaireServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$questionnaireServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef QuestionnaireServiceRef = AutoDisposeProviderRef<QuestionnaireService>;
String _$questionnaireHash() => r'7521c81b390c2704f331c47147211e00981ed244';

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

abstract class _$Questionnaire
    extends BuildlessAutoDisposeAsyncNotifier<TemplateAssignment> {
  late final String channelId;
  late final String assignmentId;

  FutureOr<TemplateAssignment> build({
    required String channelId,
    required String assignmentId,
  });
}

/// Provider for loading and caching TemplateAssignment data
///
/// Copied from [Questionnaire].
@ProviderFor(Questionnaire)
const questionnaireProvider = QuestionnaireFamily();

/// Provider for loading and caching TemplateAssignment data
///
/// Copied from [Questionnaire].
class QuestionnaireFamily extends Family<AsyncValue<TemplateAssignment>> {
  /// Provider for loading and caching TemplateAssignment data
  ///
  /// Copied from [Questionnaire].
  const QuestionnaireFamily();

  /// Provider for loading and caching TemplateAssignment data
  ///
  /// Copied from [Questionnaire].
  QuestionnaireProvider call({
    required String channelId,
    required String assignmentId,
  }) {
    return QuestionnaireProvider(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  @override
  QuestionnaireProvider getProviderOverride(
    covariant QuestionnaireProvider provider,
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
  String? get name => r'questionnaireProvider';
}

/// Provider for loading and caching TemplateAssignment data
///
/// Copied from [Questionnaire].
class QuestionnaireProvider extends AutoDisposeAsyncNotifierProviderImpl<
    Questionnaire, TemplateAssignment> {
  /// Provider for loading and caching TemplateAssignment data
  ///
  /// Copied from [Questionnaire].
  QuestionnaireProvider({
    required String channelId,
    required String assignmentId,
  }) : this._internal(
          () => Questionnaire()
            ..channelId = channelId
            ..assignmentId = assignmentId,
          from: questionnaireProvider,
          name: r'questionnaireProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$questionnaireHash,
          dependencies: QuestionnaireFamily._dependencies,
          allTransitiveDependencies:
              QuestionnaireFamily._allTransitiveDependencies,
          channelId: channelId,
          assignmentId: assignmentId,
        );

  QuestionnaireProvider._internal(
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
  FutureOr<TemplateAssignment> runNotifierBuild(
    covariant Questionnaire notifier,
  ) {
    return notifier.build(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  @override
  Override overrideWith(Questionnaire Function() create) {
    return ProviderOverride(
      origin: this,
      override: QuestionnaireProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<Questionnaire, TemplateAssignment>
      createElement() {
    return _QuestionnaireProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuestionnaireProvider &&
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
mixin QuestionnaireRef
    on AutoDisposeAsyncNotifierProviderRef<TemplateAssignment> {
  /// The parameter `channelId` of this provider.
  String get channelId;

  /// The parameter `assignmentId` of this provider.
  String get assignmentId;
}

class _QuestionnaireProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<Questionnaire,
        TemplateAssignment> with QuestionnaireRef {
  _QuestionnaireProviderElement(super.provider);

  @override
  String get channelId => (origin as QuestionnaireProvider).channelId;
  @override
  String get assignmentId => (origin as QuestionnaireProvider).assignmentId;
}

String _$channelQuestionnairesHash() =>
    r'f1364290074d5c0cf4e3e40ff8914bb2f80316c5';

abstract class _$ChannelQuestionnaires
    extends BuildlessAutoDisposeAsyncNotifier<List<TemplateAssignment>> {
  late final String channelId;

  FutureOr<List<TemplateAssignment>> build({
    required String channelId,
  });
}

/// Provider for loading all assignments for a channel
///
/// Copied from [ChannelQuestionnaires].
@ProviderFor(ChannelQuestionnaires)
const channelQuestionnairesProvider = ChannelQuestionnairesFamily();

/// Provider for loading all assignments for a channel
///
/// Copied from [ChannelQuestionnaires].
class ChannelQuestionnairesFamily
    extends Family<AsyncValue<List<TemplateAssignment>>> {
  /// Provider for loading all assignments for a channel
  ///
  /// Copied from [ChannelQuestionnaires].
  const ChannelQuestionnairesFamily();

  /// Provider for loading all assignments for a channel
  ///
  /// Copied from [ChannelQuestionnaires].
  ChannelQuestionnairesProvider call({
    required String channelId,
  }) {
    return ChannelQuestionnairesProvider(
      channelId: channelId,
    );
  }

  @override
  ChannelQuestionnairesProvider getProviderOverride(
    covariant ChannelQuestionnairesProvider provider,
  ) {
    return call(
      channelId: provider.channelId,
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
  String? get name => r'channelQuestionnairesProvider';
}

/// Provider for loading all assignments for a channel
///
/// Copied from [ChannelQuestionnaires].
class ChannelQuestionnairesProvider
    extends AutoDisposeAsyncNotifierProviderImpl<ChannelQuestionnaires,
        List<TemplateAssignment>> {
  /// Provider for loading all assignments for a channel
  ///
  /// Copied from [ChannelQuestionnaires].
  ChannelQuestionnairesProvider({
    required String channelId,
  }) : this._internal(
          () => ChannelQuestionnaires()..channelId = channelId,
          from: channelQuestionnairesProvider,
          name: r'channelQuestionnairesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$channelQuestionnairesHash,
          dependencies: ChannelQuestionnairesFamily._dependencies,
          allTransitiveDependencies:
              ChannelQuestionnairesFamily._allTransitiveDependencies,
          channelId: channelId,
        );

  ChannelQuestionnairesProvider._internal(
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
  FutureOr<List<TemplateAssignment>> runNotifierBuild(
    covariant ChannelQuestionnaires notifier,
  ) {
    return notifier.build(
      channelId: channelId,
    );
  }

  @override
  Override overrideWith(ChannelQuestionnaires Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChannelQuestionnairesProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<ChannelQuestionnaires,
      List<TemplateAssignment>> createElement() {
    return _ChannelQuestionnairesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChannelQuestionnairesProvider &&
        other.channelId == channelId;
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
mixin ChannelQuestionnairesRef
    on AutoDisposeAsyncNotifierProviderRef<List<TemplateAssignment>> {
  /// The parameter `channelId` of this provider.
  String get channelId;
}

class _ChannelQuestionnairesProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ChannelQuestionnaires,
        List<TemplateAssignment>> with ChannelQuestionnairesRef {
  _ChannelQuestionnairesProviderElement(super.provider);

  @override
  String get channelId => (origin as ChannelQuestionnairesProvider).channelId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
