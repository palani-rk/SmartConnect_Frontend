// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'questionnaire_navigation_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NavigationPoint {
  int get sectionIndex => throw _privateConstructorUsedError;
  int get questionIndex => throw _privateConstructorUsedError;

  /// Create a copy of NavigationPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavigationPointCopyWith<NavigationPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationPointCopyWith<$Res> {
  factory $NavigationPointCopyWith(
          NavigationPoint value, $Res Function(NavigationPoint) then) =
      _$NavigationPointCopyWithImpl<$Res, NavigationPoint>;
  @useResult
  $Res call({int sectionIndex, int questionIndex});
}

/// @nodoc
class _$NavigationPointCopyWithImpl<$Res, $Val extends NavigationPoint>
    implements $NavigationPointCopyWith<$Res> {
  _$NavigationPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionIndex = null,
    Object? questionIndex = null,
  }) {
    return _then(_value.copyWith(
      sectionIndex: null == sectionIndex
          ? _value.sectionIndex
          : sectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      questionIndex: null == questionIndex
          ? _value.questionIndex
          : questionIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NavigationPointImplCopyWith<$Res>
    implements $NavigationPointCopyWith<$Res> {
  factory _$$NavigationPointImplCopyWith(_$NavigationPointImpl value,
          $Res Function(_$NavigationPointImpl) then) =
      __$$NavigationPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int sectionIndex, int questionIndex});
}

/// @nodoc
class __$$NavigationPointImplCopyWithImpl<$Res>
    extends _$NavigationPointCopyWithImpl<$Res, _$NavigationPointImpl>
    implements _$$NavigationPointImplCopyWith<$Res> {
  __$$NavigationPointImplCopyWithImpl(
      _$NavigationPointImpl _value, $Res Function(_$NavigationPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionIndex = null,
    Object? questionIndex = null,
  }) {
    return _then(_$NavigationPointImpl(
      sectionIndex: null == sectionIndex
          ? _value.sectionIndex
          : sectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      questionIndex: null == questionIndex
          ? _value.questionIndex
          : questionIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$NavigationPointImpl implements _NavigationPoint {
  const _$NavigationPointImpl(
      {required this.sectionIndex, required this.questionIndex});

  @override
  final int sectionIndex;
  @override
  final int questionIndex;

  @override
  String toString() {
    return 'NavigationPoint(sectionIndex: $sectionIndex, questionIndex: $questionIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationPointImpl &&
            (identical(other.sectionIndex, sectionIndex) ||
                other.sectionIndex == sectionIndex) &&
            (identical(other.questionIndex, questionIndex) ||
                other.questionIndex == questionIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, sectionIndex, questionIndex);

  /// Create a copy of NavigationPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationPointImplCopyWith<_$NavigationPointImpl> get copyWith =>
      __$$NavigationPointImplCopyWithImpl<_$NavigationPointImpl>(
          this, _$identity);
}

abstract class _NavigationPoint implements NavigationPoint {
  const factory _NavigationPoint(
      {required final int sectionIndex,
      required final int questionIndex}) = _$NavigationPointImpl;

  @override
  int get sectionIndex;
  @override
  int get questionIndex;

  /// Create a copy of NavigationPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationPointImplCopyWith<_$NavigationPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$QuestionnaireNavigationState {
  int get currentSectionIndex => throw _privateConstructorUsedError;
  int get currentQuestionIndex => throw _privateConstructorUsedError;
  List<NavigationPoint> get navigationHistory =>
      throw _privateConstructorUsedError;

  /// Create a copy of QuestionnaireNavigationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionnaireNavigationStateCopyWith<QuestionnaireNavigationState>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionnaireNavigationStateCopyWith<$Res> {
  factory $QuestionnaireNavigationStateCopyWith(
          QuestionnaireNavigationState value,
          $Res Function(QuestionnaireNavigationState) then) =
      _$QuestionnaireNavigationStateCopyWithImpl<$Res,
          QuestionnaireNavigationState>;
  @useResult
  $Res call(
      {int currentSectionIndex,
      int currentQuestionIndex,
      List<NavigationPoint> navigationHistory});
}

/// @nodoc
class _$QuestionnaireNavigationStateCopyWithImpl<$Res,
        $Val extends QuestionnaireNavigationState>
    implements $QuestionnaireNavigationStateCopyWith<$Res> {
  _$QuestionnaireNavigationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionnaireNavigationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSectionIndex = null,
    Object? currentQuestionIndex = null,
    Object? navigationHistory = null,
  }) {
    return _then(_value.copyWith(
      currentSectionIndex: null == currentSectionIndex
          ? _value.currentSectionIndex
          : currentSectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      currentQuestionIndex: null == currentQuestionIndex
          ? _value.currentQuestionIndex
          : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      navigationHistory: null == navigationHistory
          ? _value.navigationHistory
          : navigationHistory // ignore: cast_nullable_to_non_nullable
              as List<NavigationPoint>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionnaireNavigationStateImplCopyWith<$Res>
    implements $QuestionnaireNavigationStateCopyWith<$Res> {
  factory _$$QuestionnaireNavigationStateImplCopyWith(
          _$QuestionnaireNavigationStateImpl value,
          $Res Function(_$QuestionnaireNavigationStateImpl) then) =
      __$$QuestionnaireNavigationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int currentSectionIndex,
      int currentQuestionIndex,
      List<NavigationPoint> navigationHistory});
}

/// @nodoc
class __$$QuestionnaireNavigationStateImplCopyWithImpl<$Res>
    extends _$QuestionnaireNavigationStateCopyWithImpl<$Res,
        _$QuestionnaireNavigationStateImpl>
    implements _$$QuestionnaireNavigationStateImplCopyWith<$Res> {
  __$$QuestionnaireNavigationStateImplCopyWithImpl(
      _$QuestionnaireNavigationStateImpl _value,
      $Res Function(_$QuestionnaireNavigationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionnaireNavigationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSectionIndex = null,
    Object? currentQuestionIndex = null,
    Object? navigationHistory = null,
  }) {
    return _then(_$QuestionnaireNavigationStateImpl(
      currentSectionIndex: null == currentSectionIndex
          ? _value.currentSectionIndex
          : currentSectionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      currentQuestionIndex: null == currentQuestionIndex
          ? _value.currentQuestionIndex
          : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
              as int,
      navigationHistory: null == navigationHistory
          ? _value._navigationHistory
          : navigationHistory // ignore: cast_nullable_to_non_nullable
              as List<NavigationPoint>,
    ));
  }
}

/// @nodoc

class _$QuestionnaireNavigationStateImpl
    implements _QuestionnaireNavigationState {
  const _$QuestionnaireNavigationStateImpl(
      {required this.currentSectionIndex,
      required this.currentQuestionIndex,
      required final List<NavigationPoint> navigationHistory})
      : _navigationHistory = navigationHistory;

  @override
  final int currentSectionIndex;
  @override
  final int currentQuestionIndex;
  final List<NavigationPoint> _navigationHistory;
  @override
  List<NavigationPoint> get navigationHistory {
    if (_navigationHistory is EqualUnmodifiableListView)
      return _navigationHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_navigationHistory);
  }

  @override
  String toString() {
    return 'QuestionnaireNavigationState(currentSectionIndex: $currentSectionIndex, currentQuestionIndex: $currentQuestionIndex, navigationHistory: $navigationHistory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionnaireNavigationStateImpl &&
            (identical(other.currentSectionIndex, currentSectionIndex) ||
                other.currentSectionIndex == currentSectionIndex) &&
            (identical(other.currentQuestionIndex, currentQuestionIndex) ||
                other.currentQuestionIndex == currentQuestionIndex) &&
            const DeepCollectionEquality()
                .equals(other._navigationHistory, _navigationHistory));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentSectionIndex,
      currentQuestionIndex,
      const DeepCollectionEquality().hash(_navigationHistory));

  /// Create a copy of QuestionnaireNavigationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionnaireNavigationStateImplCopyWith<
          _$QuestionnaireNavigationStateImpl>
      get copyWith => __$$QuestionnaireNavigationStateImplCopyWithImpl<
          _$QuestionnaireNavigationStateImpl>(this, _$identity);
}

abstract class _QuestionnaireNavigationState
    implements QuestionnaireNavigationState {
  const factory _QuestionnaireNavigationState(
          {required final int currentSectionIndex,
          required final int currentQuestionIndex,
          required final List<NavigationPoint> navigationHistory}) =
      _$QuestionnaireNavigationStateImpl;

  @override
  int get currentSectionIndex;
  @override
  int get currentQuestionIndex;
  @override
  List<NavigationPoint> get navigationHistory;

  /// Create a copy of QuestionnaireNavigationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionnaireNavigationStateImplCopyWith<
          _$QuestionnaireNavigationStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
