// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'questionnaire_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuestionnaireResponseData _$QuestionnaireResponseDataFromJson(
    Map<String, dynamic> json) {
  return _QuestionnaireResponseData.fromJson(json);
}

/// @nodoc
mixin _$QuestionnaireResponseData {
  String get assignmentId => throw _privateConstructorUsedError;
  String get channelId => throw _privateConstructorUsedError;
  Map<String, SectionResponse> get sectionResponses =>
      throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this QuestionnaireResponseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionnaireResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionnaireResponseDataCopyWith<QuestionnaireResponseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionnaireResponseDataCopyWith<$Res> {
  factory $QuestionnaireResponseDataCopyWith(QuestionnaireResponseData value,
          $Res Function(QuestionnaireResponseData) then) =
      _$QuestionnaireResponseDataCopyWithImpl<$Res, QuestionnaireResponseData>;
  @useResult
  $Res call(
      {String assignmentId,
      String channelId,
      Map<String, SectionResponse> sectionResponses,
      DateTime? startedAt,
      DateTime? completedAt});
}

/// @nodoc
class _$QuestionnaireResponseDataCopyWithImpl<$Res,
        $Val extends QuestionnaireResponseData>
    implements $QuestionnaireResponseDataCopyWith<$Res> {
  _$QuestionnaireResponseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionnaireResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? channelId = null,
    Object? sectionResponses = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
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
      sectionResponses: null == sectionResponses
          ? _value.sectionResponses
          : sectionResponses // ignore: cast_nullable_to_non_nullable
              as Map<String, SectionResponse>,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionnaireResponseDataImplCopyWith<$Res>
    implements $QuestionnaireResponseDataCopyWith<$Res> {
  factory _$$QuestionnaireResponseDataImplCopyWith(
          _$QuestionnaireResponseDataImpl value,
          $Res Function(_$QuestionnaireResponseDataImpl) then) =
      __$$QuestionnaireResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String assignmentId,
      String channelId,
      Map<String, SectionResponse> sectionResponses,
      DateTime? startedAt,
      DateTime? completedAt});
}

/// @nodoc
class __$$QuestionnaireResponseDataImplCopyWithImpl<$Res>
    extends _$QuestionnaireResponseDataCopyWithImpl<$Res,
        _$QuestionnaireResponseDataImpl>
    implements _$$QuestionnaireResponseDataImplCopyWith<$Res> {
  __$$QuestionnaireResponseDataImplCopyWithImpl(
      _$QuestionnaireResponseDataImpl _value,
      $Res Function(_$QuestionnaireResponseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionnaireResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignmentId = null,
    Object? channelId = null,
    Object? sectionResponses = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_$QuestionnaireResponseDataImpl(
      assignmentId: null == assignmentId
          ? _value.assignmentId
          : assignmentId // ignore: cast_nullable_to_non_nullable
              as String,
      channelId: null == channelId
          ? _value.channelId
          : channelId // ignore: cast_nullable_to_non_nullable
              as String,
      sectionResponses: null == sectionResponses
          ? _value._sectionResponses
          : sectionResponses // ignore: cast_nullable_to_non_nullable
              as Map<String, SectionResponse>,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionnaireResponseDataImpl implements _QuestionnaireResponseData {
  const _$QuestionnaireResponseDataImpl(
      {required this.assignmentId,
      required this.channelId,
      required final Map<String, SectionResponse> sectionResponses,
      this.startedAt,
      this.completedAt})
      : _sectionResponses = sectionResponses;

  factory _$QuestionnaireResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionnaireResponseDataImplFromJson(json);

  @override
  final String assignmentId;
  @override
  final String channelId;
  final Map<String, SectionResponse> _sectionResponses;
  @override
  Map<String, SectionResponse> get sectionResponses {
    if (_sectionResponses is EqualUnmodifiableMapView) return _sectionResponses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_sectionResponses);
  }

  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;

  @override
  String toString() {
    return 'QuestionnaireResponseData(assignmentId: $assignmentId, channelId: $channelId, sectionResponses: $sectionResponses, startedAt: $startedAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionnaireResponseDataImpl &&
            (identical(other.assignmentId, assignmentId) ||
                other.assignmentId == assignmentId) &&
            (identical(other.channelId, channelId) ||
                other.channelId == channelId) &&
            const DeepCollectionEquality()
                .equals(other._sectionResponses, _sectionResponses) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      assignmentId,
      channelId,
      const DeepCollectionEquality().hash(_sectionResponses),
      startedAt,
      completedAt);

  /// Create a copy of QuestionnaireResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionnaireResponseDataImplCopyWith<_$QuestionnaireResponseDataImpl>
      get copyWith => __$$QuestionnaireResponseDataImplCopyWithImpl<
          _$QuestionnaireResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionnaireResponseDataImplToJson(
      this,
    );
  }
}

abstract class _QuestionnaireResponseData implements QuestionnaireResponseData {
  const factory _QuestionnaireResponseData(
      {required final String assignmentId,
      required final String channelId,
      required final Map<String, SectionResponse> sectionResponses,
      final DateTime? startedAt,
      final DateTime? completedAt}) = _$QuestionnaireResponseDataImpl;

  factory _QuestionnaireResponseData.fromJson(Map<String, dynamic> json) =
      _$QuestionnaireResponseDataImpl.fromJson;

  @override
  String get assignmentId;
  @override
  String get channelId;
  @override
  Map<String, SectionResponse> get sectionResponses;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;

  /// Create a copy of QuestionnaireResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionnaireResponseDataImplCopyWith<_$QuestionnaireResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
