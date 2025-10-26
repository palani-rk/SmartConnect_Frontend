// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assignment_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AssignmentSettings _$AssignmentSettingsFromJson(Map<String, dynamic> json) {
  return _AssignmentSettings.fromJson(json);
}

/// @nodoc
mixin _$AssignmentSettings {
  List<String>? get hiddenSections => throw _privateConstructorUsedError;
  Map<String, bool>? get requiredOverrides =>
      throw _privateConstructorUsedError;
  Map<String, dynamic>? get customValidation =>
      throw _privateConstructorUsedError;

  /// Serializes this AssignmentSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssignmentSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssignmentSettingsCopyWith<AssignmentSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssignmentSettingsCopyWith<$Res> {
  factory $AssignmentSettingsCopyWith(
          AssignmentSettings value, $Res Function(AssignmentSettings) then) =
      _$AssignmentSettingsCopyWithImpl<$Res, AssignmentSettings>;
  @useResult
  $Res call(
      {List<String>? hiddenSections,
      Map<String, bool>? requiredOverrides,
      Map<String, dynamic>? customValidation});
}

/// @nodoc
class _$AssignmentSettingsCopyWithImpl<$Res, $Val extends AssignmentSettings>
    implements $AssignmentSettingsCopyWith<$Res> {
  _$AssignmentSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssignmentSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hiddenSections = freezed,
    Object? requiredOverrides = freezed,
    Object? customValidation = freezed,
  }) {
    return _then(_value.copyWith(
      hiddenSections: freezed == hiddenSections
          ? _value.hiddenSections
          : hiddenSections // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      requiredOverrides: freezed == requiredOverrides
          ? _value.requiredOverrides
          : requiredOverrides // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>?,
      customValidation: freezed == customValidation
          ? _value.customValidation
          : customValidation // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AssignmentSettingsImplCopyWith<$Res>
    implements $AssignmentSettingsCopyWith<$Res> {
  factory _$$AssignmentSettingsImplCopyWith(_$AssignmentSettingsImpl value,
          $Res Function(_$AssignmentSettingsImpl) then) =
      __$$AssignmentSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<String>? hiddenSections,
      Map<String, bool>? requiredOverrides,
      Map<String, dynamic>? customValidation});
}

/// @nodoc
class __$$AssignmentSettingsImplCopyWithImpl<$Res>
    extends _$AssignmentSettingsCopyWithImpl<$Res, _$AssignmentSettingsImpl>
    implements _$$AssignmentSettingsImplCopyWith<$Res> {
  __$$AssignmentSettingsImplCopyWithImpl(_$AssignmentSettingsImpl _value,
      $Res Function(_$AssignmentSettingsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AssignmentSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hiddenSections = freezed,
    Object? requiredOverrides = freezed,
    Object? customValidation = freezed,
  }) {
    return _then(_$AssignmentSettingsImpl(
      hiddenSections: freezed == hiddenSections
          ? _value._hiddenSections
          : hiddenSections // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      requiredOverrides: freezed == requiredOverrides
          ? _value._requiredOverrides
          : requiredOverrides // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>?,
      customValidation: freezed == customValidation
          ? _value._customValidation
          : customValidation // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AssignmentSettingsImpl implements _AssignmentSettings {
  const _$AssignmentSettingsImpl(
      {final List<String>? hiddenSections,
      final Map<String, bool>? requiredOverrides,
      final Map<String, dynamic>? customValidation})
      : _hiddenSections = hiddenSections,
        _requiredOverrides = requiredOverrides,
        _customValidation = customValidation;

  factory _$AssignmentSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssignmentSettingsImplFromJson(json);

  final List<String>? _hiddenSections;
  @override
  List<String>? get hiddenSections {
    final value = _hiddenSections;
    if (value == null) return null;
    if (_hiddenSections is EqualUnmodifiableListView) return _hiddenSections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, bool>? _requiredOverrides;
  @override
  Map<String, bool>? get requiredOverrides {
    final value = _requiredOverrides;
    if (value == null) return null;
    if (_requiredOverrides is EqualUnmodifiableMapView)
      return _requiredOverrides;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _customValidation;
  @override
  Map<String, dynamic>? get customValidation {
    final value = _customValidation;
    if (value == null) return null;
    if (_customValidation is EqualUnmodifiableMapView) return _customValidation;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'AssignmentSettings(hiddenSections: $hiddenSections, requiredOverrides: $requiredOverrides, customValidation: $customValidation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignmentSettingsImpl &&
            const DeepCollectionEquality()
                .equals(other._hiddenSections, _hiddenSections) &&
            const DeepCollectionEquality()
                .equals(other._requiredOverrides, _requiredOverrides) &&
            const DeepCollectionEquality()
                .equals(other._customValidation, _customValidation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_hiddenSections),
      const DeepCollectionEquality().hash(_requiredOverrides),
      const DeepCollectionEquality().hash(_customValidation));

  /// Create a copy of AssignmentSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignmentSettingsImplCopyWith<_$AssignmentSettingsImpl> get copyWith =>
      __$$AssignmentSettingsImplCopyWithImpl<_$AssignmentSettingsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssignmentSettingsImplToJson(
      this,
    );
  }
}

abstract class _AssignmentSettings implements AssignmentSettings {
  const factory _AssignmentSettings(
      {final List<String>? hiddenSections,
      final Map<String, bool>? requiredOverrides,
      final Map<String, dynamic>? customValidation}) = _$AssignmentSettingsImpl;

  factory _AssignmentSettings.fromJson(Map<String, dynamic> json) =
      _$AssignmentSettingsImpl.fromJson;

  @override
  List<String>? get hiddenSections;
  @override
  Map<String, bool>? get requiredOverrides;
  @override
  Map<String, dynamic>? get customValidation;

  /// Create a copy of AssignmentSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignmentSettingsImplCopyWith<_$AssignmentSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
