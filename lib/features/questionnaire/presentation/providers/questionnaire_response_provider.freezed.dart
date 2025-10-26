// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'questionnaire_response_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$QuestionnaireResponseState {
  String get assignmentId => throw _privateConstructorUsedError;
  String get channelId =>
      throw _privateConstructorUsedError; // Current section responses (in-memory) - using OpenAPI DTOs
  BuiltList<QuestionResponseDto> get currentSectionResponses =>
      throw _privateConstructorUsedError; // Completed sections (saved to server)
  Set<String> get completedSections =>
      throw _privateConstructorUsedError; // Loading state
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of QuestionnaireResponseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionnaireResponseStateCopyWith<QuestionnaireResponseState>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionnaireResponseStateCopyWith<$Res> {
  factory $QuestionnaireResponseStateCopyWith(QuestionnaireResponseState value,
          $Res Function(QuestionnaireResponseState) then) =
      _$QuestionnaireResponseStateCopyWithImpl<$Res,
          QuestionnaireResponseState>;
  @useResult
  $Res call(
      {String assignmentId,
      String channelId,
      BuiltList<QuestionResponseDto> currentSectionResponses,
      Set<String> completedSections,
      bool isLoading,
      String? error});
}

/// @nodoc
class _$QuestionnaireResponseStateCopyWithImpl<$Res,
        $Val extends QuestionnaireResponseState>
    implements $QuestionnaireResponseStateCopyWith<$Res> {
  _$QuestionnaireResponseStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionnaireResponseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? channelId = null,
    Object? currentSectionResponses = null,
    Object? completedSections = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      assignmentId: null == assignmentId
          ? _value.assignmentId
          : assignmentId // ignore: cast_nullable_to_non_nullable
              as String,
      channelId: null == channelId
          ? _value.channelId
          : channelId // ignore: cast_nullable_to_non_nullable
              as String,
      currentSectionResponses: null == currentSectionResponses
          ? _value.currentSectionResponses
          : currentSectionResponses // ignore: cast_nullable_to_non_nullable
              as BuiltList<QuestionResponseDto>,
      completedSections: null == completedSections
          ? _value.completedSections
          : completedSections // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionnaireResponseStateImplCopyWith<$Res>
    implements $QuestionnaireResponseStateCopyWith<$Res> {
  factory _$$QuestionnaireResponseStateImplCopyWith(
          _$QuestionnaireResponseStateImpl value,
          $Res Function(_$QuestionnaireResponseStateImpl) then) =
      __$$QuestionnaireResponseStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String assignmentId,
      String channelId,
      BuiltList<QuestionResponseDto> currentSectionResponses,
      Set<String> completedSections,
      bool isLoading,
      String? error});
}

/// @nodoc
class __$$QuestionnaireResponseStateImplCopyWithImpl<$Res>
    extends _$QuestionnaireResponseStateCopyWithImpl<$Res,
        _$QuestionnaireResponseStateImpl>
    implements _$$QuestionnaireResponseStateImplCopyWith<$Res> {
  __$$QuestionnaireResponseStateImplCopyWithImpl(
      _$QuestionnaireResponseStateImpl _value,
      $Res Function(_$QuestionnaireResponseStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionnaireResponseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? channelId = null,
    Object? currentSectionResponses = null,
    Object? completedSections = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_$QuestionnaireResponseStateImpl(
      assignmentId: null == assignmentId
          ? _value.assignmentId
          : assignmentId // ignore: cast_nullable_to_non_nullable
              as String,
      channelId: null == channelId
          ? _value.channelId
          : channelId // ignore: cast_nullable_to_non_nullable
              as String,
      currentSectionResponses: null == currentSectionResponses
          ? _value.currentSectionResponses
          : currentSectionResponses // ignore: cast_nullable_to_non_nullable
              as BuiltList<QuestionResponseDto>,
      completedSections: null == completedSections
          ? _value._completedSections
          : completedSections // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$QuestionnaireResponseStateImpl implements _QuestionnaireResponseState {
  const _$QuestionnaireResponseStateImpl(
      {required this.assignmentId,
      required this.channelId,
      required this.currentSectionResponses,
      required final Set<String> completedSections,
      this.isLoading = false,
      this.error})
      : _completedSections = completedSections;

  @override
  final String assignmentId;
  @override
  final String channelId;
// Current section responses (in-memory) - using OpenAPI DTOs
  @override
  final BuiltList<QuestionResponseDto> currentSectionResponses;
// Completed sections (saved to server)
  final Set<String> _completedSections;
// Completed sections (saved to server)
  @override
  Set<String> get completedSections {
    if (_completedSections is EqualUnmodifiableSetView)
      return _completedSections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_completedSections);
  }

// Loading state
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'QuestionnaireResponseState(assignmentId: $assignmentId, channelId: $channelId, currentSectionResponses: $currentSectionResponses, completedSections: $completedSections, isLoading: $isLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionnaireResponseStateImpl &&
            (identical(other.assignmentId, assignmentId) ||
                other.assignmentId == assignmentId) &&
            (identical(other.channelId, channelId) ||
                other.channelId == channelId) &&
            const DeepCollectionEquality().equals(
                other.currentSectionResponses, currentSectionResponses) &&
            const DeepCollectionEquality()
                .equals(other._completedSections, _completedSections) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      assignmentId,
      channelId,
      const DeepCollectionEquality().hash(currentSectionResponses),
      const DeepCollectionEquality().hash(_completedSections),
      isLoading,
      error);

  /// Create a copy of QuestionnaireResponseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionnaireResponseStateImplCopyWith<_$QuestionnaireResponseStateImpl>
      get copyWith => __$$QuestionnaireResponseStateImplCopyWithImpl<
          _$QuestionnaireResponseStateImpl>(this, _$identity);
}

abstract class _QuestionnaireResponseState
    implements QuestionnaireResponseState {
  const factory _QuestionnaireResponseState(
      {required final String assignmentId,
      required final String channelId,
      required final BuiltList<QuestionResponseDto> currentSectionResponses,
      required final Set<String> completedSections,
      final bool isLoading,
      final String? error}) = _$QuestionnaireResponseStateImpl;

  @override
  String get assignmentId;
  @override
  String
      get channelId; // Current section responses (in-memory) - using OpenAPI DTOs
  @override
  BuiltList<QuestionResponseDto>
      get currentSectionResponses; // Completed sections (saved to server)
  @override
  Set<String> get completedSections; // Loading state
  @override
  bool get isLoading;
  @override
  String? get error;

  /// Create a copy of QuestionnaireResponseState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionnaireResponseStateImplCopyWith<_$QuestionnaireResponseStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
