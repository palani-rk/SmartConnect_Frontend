// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'section_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SectionResponse _$SectionResponseFromJson(Map<String, dynamic> json) {
  return _SectionResponse.fromJson(json);
}

/// @nodoc
mixin _$SectionResponse {
  String get sectionKey => throw _privateConstructorUsedError;
  Map<String, QuestionResponse> get questionResponses =>
      throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this SectionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SectionResponseCopyWith<SectionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SectionResponseCopyWith<$Res> {
  factory $SectionResponseCopyWith(
          SectionResponse value, $Res Function(SectionResponse) then) =
      _$SectionResponseCopyWithImpl<$Res, SectionResponse>;
  @useResult
  $Res call(
      {String sectionKey,
      Map<String, QuestionResponse> questionResponses,
      DateTime? completedAt});
}

/// @nodoc
class _$SectionResponseCopyWithImpl<$Res, $Val extends SectionResponse>
    implements $SectionResponseCopyWith<$Res> {
  _$SectionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionKey = null,
    Object? questionResponses = null,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      sectionKey: null == sectionKey
          ? _value.sectionKey
          : sectionKey // ignore: cast_nullable_to_non_nullable
              as String,
      questionResponses: null == questionResponses
          ? _value.questionResponses
          : questionResponses // ignore: cast_nullable_to_non_nullable
              as Map<String, QuestionResponse>,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SectionResponseImplCopyWith<$Res>
    implements $SectionResponseCopyWith<$Res> {
  factory _$$SectionResponseImplCopyWith(_$SectionResponseImpl value,
          $Res Function(_$SectionResponseImpl) then) =
      __$$SectionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String sectionKey,
      Map<String, QuestionResponse> questionResponses,
      DateTime? completedAt});
}

/// @nodoc
class __$$SectionResponseImplCopyWithImpl<$Res>
    extends _$SectionResponseCopyWithImpl<$Res, _$SectionResponseImpl>
    implements _$$SectionResponseImplCopyWith<$Res> {
  __$$SectionResponseImplCopyWithImpl(
      _$SectionResponseImpl _value, $Res Function(_$SectionResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionKey = null,
    Object? questionResponses = null,
    Object? completedAt = freezed,
  }) {
    return _then(_$SectionResponseImpl(
      sectionKey: null == sectionKey
          ? _value.sectionKey
          : sectionKey // ignore: cast_nullable_to_non_nullable
              as String,
      questionResponses: null == questionResponses
          ? _value._questionResponses
          : questionResponses // ignore: cast_nullable_to_non_nullable
              as Map<String, QuestionResponse>,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SectionResponseImpl implements _SectionResponse {
  const _$SectionResponseImpl(
      {required this.sectionKey,
      required final Map<String, QuestionResponse> questionResponses,
      this.completedAt})
      : _questionResponses = questionResponses;

  factory _$SectionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SectionResponseImplFromJson(json);

  @override
  final String sectionKey;
  final Map<String, QuestionResponse> _questionResponses;
  @override
  Map<String, QuestionResponse> get questionResponses {
    if (_questionResponses is EqualUnmodifiableMapView)
      return _questionResponses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_questionResponses);
  }

  @override
  final DateTime? completedAt;

  @override
  String toString() {
    return 'SectionResponse(sectionKey: $sectionKey, questionResponses: $questionResponses, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SectionResponseImpl &&
            (identical(other.sectionKey, sectionKey) ||
                other.sectionKey == sectionKey) &&
            const DeepCollectionEquality()
                .equals(other._questionResponses, _questionResponses) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sectionKey,
      const DeepCollectionEquality().hash(_questionResponses), completedAt);

  /// Create a copy of SectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SectionResponseImplCopyWith<_$SectionResponseImpl> get copyWith =>
      __$$SectionResponseImplCopyWithImpl<_$SectionResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SectionResponseImplToJson(
      this,
    );
  }
}

abstract class _SectionResponse implements SectionResponse {
  const factory _SectionResponse(
      {required final String sectionKey,
      required final Map<String, QuestionResponse> questionResponses,
      final DateTime? completedAt}) = _$SectionResponseImpl;

  factory _SectionResponse.fromJson(Map<String, dynamic> json) =
      _$SectionResponseImpl.fromJson;

  @override
  String get sectionKey;
  @override
  Map<String, QuestionResponse> get questionResponses;
  @override
  DateTime? get completedAt;

  /// Create a copy of SectionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SectionResponseImplCopyWith<_$SectionResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
