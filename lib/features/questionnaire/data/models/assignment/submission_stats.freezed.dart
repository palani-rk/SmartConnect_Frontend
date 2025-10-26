// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submission_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubmissionStats _$SubmissionStatsFromJson(Map<String, dynamic> json) {
  return _SubmissionStats.fromJson(json);
}

/// @nodoc
mixin _$SubmissionStats {
  int get totalEligibleUsers => throw _privateConstructorUsedError;
  int get totalSubmissions => throw _privateConstructorUsedError;
  int get totalInProgress => throw _privateConstructorUsedError;
  double get completionRate => throw _privateConstructorUsedError;
  DateTime? get lastSubmissionAt => throw _privateConstructorUsedError;

  /// Serializes this SubmissionStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmissionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmissionStatsCopyWith<SubmissionStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmissionStatsCopyWith<$Res> {
  factory $SubmissionStatsCopyWith(
          SubmissionStats value, $Res Function(SubmissionStats) then) =
      _$SubmissionStatsCopyWithImpl<$Res, SubmissionStats>;
  @useResult
  $Res call(
      {int totalEligibleUsers,
      int totalSubmissions,
      int totalInProgress,
      double completionRate,
      DateTime? lastSubmissionAt});
}

/// @nodoc
class _$SubmissionStatsCopyWithImpl<$Res, $Val extends SubmissionStats>
    implements $SubmissionStatsCopyWith<$Res> {
  _$SubmissionStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmissionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEligibleUsers = null,
    Object? totalSubmissions = null,
    Object? totalInProgress = null,
    Object? completionRate = null,
    Object? lastSubmissionAt = freezed,
  }) {
    return _then(_value.copyWith(
      totalEligibleUsers: null == totalEligibleUsers
          ? _value.totalEligibleUsers
          : totalEligibleUsers // ignore: cast_nullable_to_non_nullable
              as int,
      totalSubmissions: null == totalSubmissions
          ? _value.totalSubmissions
          : totalSubmissions // ignore: cast_nullable_to_non_nullable
              as int,
      totalInProgress: null == totalInProgress
          ? _value.totalInProgress
          : totalInProgress // ignore: cast_nullable_to_non_nullable
              as int,
      completionRate: null == completionRate
          ? _value.completionRate
          : completionRate // ignore: cast_nullable_to_non_nullable
              as double,
      lastSubmissionAt: freezed == lastSubmissionAt
          ? _value.lastSubmissionAt
          : lastSubmissionAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmissionStatsImplCopyWith<$Res>
    implements $SubmissionStatsCopyWith<$Res> {
  factory _$$SubmissionStatsImplCopyWith(_$SubmissionStatsImpl value,
          $Res Function(_$SubmissionStatsImpl) then) =
      __$$SubmissionStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalEligibleUsers,
      int totalSubmissions,
      int totalInProgress,
      double completionRate,
      DateTime? lastSubmissionAt});
}

/// @nodoc
class __$$SubmissionStatsImplCopyWithImpl<$Res>
    extends _$SubmissionStatsCopyWithImpl<$Res, _$SubmissionStatsImpl>
    implements _$$SubmissionStatsImplCopyWith<$Res> {
  __$$SubmissionStatsImplCopyWithImpl(
      _$SubmissionStatsImpl _value, $Res Function(_$SubmissionStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubmissionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalEligibleUsers = null,
    Object? totalSubmissions = null,
    Object? totalInProgress = null,
    Object? completionRate = null,
    Object? lastSubmissionAt = freezed,
  }) {
    return _then(_$SubmissionStatsImpl(
      totalEligibleUsers: null == totalEligibleUsers
          ? _value.totalEligibleUsers
          : totalEligibleUsers // ignore: cast_nullable_to_non_nullable
              as int,
      totalSubmissions: null == totalSubmissions
          ? _value.totalSubmissions
          : totalSubmissions // ignore: cast_nullable_to_non_nullable
              as int,
      totalInProgress: null == totalInProgress
          ? _value.totalInProgress
          : totalInProgress // ignore: cast_nullable_to_non_nullable
              as int,
      completionRate: null == completionRate
          ? _value.completionRate
          : completionRate // ignore: cast_nullable_to_non_nullable
              as double,
      lastSubmissionAt: freezed == lastSubmissionAt
          ? _value.lastSubmissionAt
          : lastSubmissionAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmissionStatsImpl implements _SubmissionStats {
  const _$SubmissionStatsImpl(
      {required this.totalEligibleUsers,
      required this.totalSubmissions,
      required this.totalInProgress,
      required this.completionRate,
      this.lastSubmissionAt});

  factory _$SubmissionStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmissionStatsImplFromJson(json);

  @override
  final int totalEligibleUsers;
  @override
  final int totalSubmissions;
  @override
  final int totalInProgress;
  @override
  final double completionRate;
  @override
  final DateTime? lastSubmissionAt;

  @override
  String toString() {
    return 'SubmissionStats(totalEligibleUsers: $totalEligibleUsers, totalSubmissions: $totalSubmissions, totalInProgress: $totalInProgress, completionRate: $completionRate, lastSubmissionAt: $lastSubmissionAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmissionStatsImpl &&
            (identical(other.totalEligibleUsers, totalEligibleUsers) ||
                other.totalEligibleUsers == totalEligibleUsers) &&
            (identical(other.totalSubmissions, totalSubmissions) ||
                other.totalSubmissions == totalSubmissions) &&
            (identical(other.totalInProgress, totalInProgress) ||
                other.totalInProgress == totalInProgress) &&
            (identical(other.completionRate, completionRate) ||
                other.completionRate == completionRate) &&
            (identical(other.lastSubmissionAt, lastSubmissionAt) ||
                other.lastSubmissionAt == lastSubmissionAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalEligibleUsers,
      totalSubmissions, totalInProgress, completionRate, lastSubmissionAt);

  /// Create a copy of SubmissionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmissionStatsImplCopyWith<_$SubmissionStatsImpl> get copyWith =>
      __$$SubmissionStatsImplCopyWithImpl<_$SubmissionStatsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmissionStatsImplToJson(
      this,
    );
  }
}

abstract class _SubmissionStats implements SubmissionStats {
  const factory _SubmissionStats(
      {required final int totalEligibleUsers,
      required final int totalSubmissions,
      required final int totalInProgress,
      required final double completionRate,
      final DateTime? lastSubmissionAt}) = _$SubmissionStatsImpl;

  factory _SubmissionStats.fromJson(Map<String, dynamic> json) =
      _$SubmissionStatsImpl.fromJson;

  @override
  int get totalEligibleUsers;
  @override
  int get totalSubmissions;
  @override
  int get totalInProgress;
  @override
  double get completionRate;
  @override
  DateTime? get lastSubmissionAt;

  /// Create a copy of SubmissionStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmissionStatsImplCopyWith<_$SubmissionStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
