// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_recording_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$RecordingState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecordingStateCopyWith<$Res> {
  factory $RecordingStateCopyWith(
    RecordingState value,
    $Res Function(RecordingState) then,
  ) = _$RecordingStateCopyWithImpl<$Res, RecordingState>;
}

/// @nodoc
class _$RecordingStateCopyWithImpl<$Res, $Val extends RecordingState>
    implements $RecordingStateCopyWith<$Res> {
  _$RecordingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$RecordingIdleImplCopyWith<$Res> {
  factory _$$RecordingIdleImplCopyWith(
    _$RecordingIdleImpl value,
    $Res Function(_$RecordingIdleImpl) then,
  ) = __$$RecordingIdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RecordingIdleImplCopyWithImpl<$Res>
    extends _$RecordingStateCopyWithImpl<$Res, _$RecordingIdleImpl>
    implements _$$RecordingIdleImplCopyWith<$Res> {
  __$$RecordingIdleImplCopyWithImpl(
    _$RecordingIdleImpl _value,
    $Res Function(_$RecordingIdleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RecordingIdleImpl
    with DiagnosticableTreeMixin
    implements _RecordingIdle {
  const _$RecordingIdleImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecordingState.idle()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'RecordingState.idle'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RecordingIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class _RecordingIdle implements RecordingState {
  const factory _RecordingIdle() = _$RecordingIdleImpl;
}

/// @nodoc
abstract class _$$RecordingActiveImplCopyWith<$Res> {
  factory _$$RecordingActiveImplCopyWith(
    _$RecordingActiveImpl value,
    $Res Function(_$RecordingActiveImpl) then,
  ) = __$$RecordingActiveImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration, List<double> waveformData, double amplitude});
}

/// @nodoc
class __$$RecordingActiveImplCopyWithImpl<$Res>
    extends _$RecordingStateCopyWithImpl<$Res, _$RecordingActiveImpl>
    implements _$$RecordingActiveImplCopyWith<$Res> {
  __$$RecordingActiveImplCopyWithImpl(
    _$RecordingActiveImpl _value,
    $Res Function(_$RecordingActiveImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? waveformData = null,
    Object? amplitude = null,
  }) {
    return _then(
      _$RecordingActiveImpl(
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
        waveformData: null == waveformData
            ? _value._waveformData
            : waveformData // ignore: cast_nullable_to_non_nullable
                  as List<double>,
        amplitude: null == amplitude
            ? _value.amplitude
            : amplitude // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$RecordingActiveImpl
    with DiagnosticableTreeMixin
    implements _RecordingActive {
  const _$RecordingActiveImpl({
    required this.duration,
    required final List<double> waveformData,
    required this.amplitude,
  }) : _waveformData = waveformData;

  @override
  final Duration duration;
  final List<double> _waveformData;
  @override
  List<double> get waveformData {
    if (_waveformData is EqualUnmodifiableListView) return _waveformData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waveformData);
  }

  @override
  final double amplitude;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecordingState.recording(duration: $duration, waveformData: $waveformData, amplitude: $amplitude)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RecordingState.recording'))
      ..add(DiagnosticsProperty('duration', duration))
      ..add(DiagnosticsProperty('waveformData', waveformData))
      ..add(DiagnosticsProperty('amplitude', amplitude));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecordingActiveImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other._waveformData,
              _waveformData,
            ) &&
            (identical(other.amplitude, amplitude) ||
                other.amplitude == amplitude));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
    amplitude,
  );

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecordingActiveImplCopyWith<_$RecordingActiveImpl> get copyWith =>
      __$$RecordingActiveImplCopyWithImpl<_$RecordingActiveImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) {
    return recording(duration, waveformData, amplitude);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) {
    return recording?.call(duration, waveformData, amplitude);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    if (recording != null) {
      return recording(duration, waveformData, amplitude);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) {
    return recording(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) {
    return recording?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) {
    if (recording != null) {
      return recording(this);
    }
    return orElse();
  }
}

abstract class _RecordingActive implements RecordingState {
  const factory _RecordingActive({
    required final Duration duration,
    required final List<double> waveformData,
    required final double amplitude,
  }) = _$RecordingActiveImpl;

  Duration get duration;
  List<double> get waveformData;
  double get amplitude;

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingActiveImplCopyWith<_$RecordingActiveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RecordingPausedImplCopyWith<$Res> {
  factory _$$RecordingPausedImplCopyWith(
    _$RecordingPausedImpl value,
    $Res Function(_$RecordingPausedImpl) then,
  ) = __$$RecordingPausedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration, List<double> waveformData});
}

/// @nodoc
class __$$RecordingPausedImplCopyWithImpl<$Res>
    extends _$RecordingStateCopyWithImpl<$Res, _$RecordingPausedImpl>
    implements _$$RecordingPausedImplCopyWith<$Res> {
  __$$RecordingPausedImplCopyWithImpl(
    _$RecordingPausedImpl _value,
    $Res Function(_$RecordingPausedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? waveformData = null}) {
    return _then(
      _$RecordingPausedImpl(
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
        waveformData: null == waveformData
            ? _value._waveformData
            : waveformData // ignore: cast_nullable_to_non_nullable
                  as List<double>,
      ),
    );
  }
}

/// @nodoc

class _$RecordingPausedImpl
    with DiagnosticableTreeMixin
    implements _RecordingPaused {
  const _$RecordingPausedImpl({
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final Duration duration;
  final List<double> _waveformData;
  @override
  List<double> get waveformData {
    if (_waveformData is EqualUnmodifiableListView) return _waveformData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waveformData);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecordingState.paused(duration: $duration, waveformData: $waveformData)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RecordingState.paused'))
      ..add(DiagnosticsProperty('duration', duration))
      ..add(DiagnosticsProperty('waveformData', waveformData));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecordingPausedImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other._waveformData,
              _waveformData,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecordingPausedImplCopyWith<_$RecordingPausedImpl> get copyWith =>
      __$$RecordingPausedImplCopyWithImpl<_$RecordingPausedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) {
    return paused(duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) {
    return paused?.call(duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    if (paused != null) {
      return paused(duration, waveformData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) {
    return paused(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) {
    return paused?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) {
    if (paused != null) {
      return paused(this);
    }
    return orElse();
  }
}

abstract class _RecordingPaused implements RecordingState {
  const factory _RecordingPaused({
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$RecordingPausedImpl;

  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingPausedImplCopyWith<_$RecordingPausedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RecordingStoppedImplCopyWith<$Res> {
  factory _$$RecordingStoppedImplCopyWith(
    _$RecordingStoppedImpl value,
    $Res Function(_$RecordingStoppedImpl) then,
  ) = __$$RecordingStoppedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration, List<double> waveformData});
}

/// @nodoc
class __$$RecordingStoppedImplCopyWithImpl<$Res>
    extends _$RecordingStateCopyWithImpl<$Res, _$RecordingStoppedImpl>
    implements _$$RecordingStoppedImplCopyWith<$Res> {
  __$$RecordingStoppedImplCopyWithImpl(
    _$RecordingStoppedImpl _value,
    $Res Function(_$RecordingStoppedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? waveformData = null}) {
    return _then(
      _$RecordingStoppedImpl(
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
        waveformData: null == waveformData
            ? _value._waveformData
            : waveformData // ignore: cast_nullable_to_non_nullable
                  as List<double>,
      ),
    );
  }
}

/// @nodoc

class _$RecordingStoppedImpl
    with DiagnosticableTreeMixin
    implements _RecordingStopped {
  const _$RecordingStoppedImpl({
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final Duration duration;
  final List<double> _waveformData;
  @override
  List<double> get waveformData {
    if (_waveformData is EqualUnmodifiableListView) return _waveformData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waveformData);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecordingState.stopped(duration: $duration, waveformData: $waveformData)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RecordingState.stopped'))
      ..add(DiagnosticsProperty('duration', duration))
      ..add(DiagnosticsProperty('waveformData', waveformData));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecordingStoppedImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other._waveformData,
              _waveformData,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecordingStoppedImplCopyWith<_$RecordingStoppedImpl> get copyWith =>
      __$$RecordingStoppedImplCopyWithImpl<_$RecordingStoppedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) {
    return stopped(duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) {
    return stopped?.call(duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    if (stopped != null) {
      return stopped(duration, waveformData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) {
    return stopped(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) {
    return stopped?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) {
    if (stopped != null) {
      return stopped(this);
    }
    return orElse();
  }
}

abstract class _RecordingStopped implements RecordingState {
  const factory _RecordingStopped({
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$RecordingStoppedImpl;

  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingStoppedImplCopyWith<_$RecordingStoppedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RecordingCancelledImplCopyWith<$Res> {
  factory _$$RecordingCancelledImplCopyWith(
    _$RecordingCancelledImpl value,
    $Res Function(_$RecordingCancelledImpl) then,
  ) = __$$RecordingCancelledImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RecordingCancelledImplCopyWithImpl<$Res>
    extends _$RecordingStateCopyWithImpl<$Res, _$RecordingCancelledImpl>
    implements _$$RecordingCancelledImplCopyWith<$Res> {
  __$$RecordingCancelledImplCopyWithImpl(
    _$RecordingCancelledImpl _value,
    $Res Function(_$RecordingCancelledImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecordingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RecordingCancelledImpl
    with DiagnosticableTreeMixin
    implements _RecordingCancelled {
  const _$RecordingCancelledImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RecordingState.cancelled()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'RecordingState.cancelled'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RecordingCancelledImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )
    recording,
    required TResult Function(Duration duration, List<double> waveformData)
    paused,
    required TResult Function(Duration duration, List<double> waveformData)
    stopped,
    required TResult Function() cancelled,
  }) {
    return cancelled();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult? Function(Duration duration, List<double> waveformData)? paused,
    TResult? Function(Duration duration, List<double> waveformData)? stopped,
    TResult? Function()? cancelled,
  }) {
    return cancelled?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
    )?
    recording,
    TResult Function(Duration duration, List<double> waveformData)? paused,
    TResult Function(Duration duration, List<double> waveformData)? stopped,
    TResult Function()? cancelled,
    required TResult orElse(),
  }) {
    if (cancelled != null) {
      return cancelled();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RecordingIdle value) idle,
    required TResult Function(_RecordingActive value) recording,
    required TResult Function(_RecordingPaused value) paused,
    required TResult Function(_RecordingStopped value) stopped,
    required TResult Function(_RecordingCancelled value) cancelled,
  }) {
    return cancelled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RecordingIdle value)? idle,
    TResult? Function(_RecordingActive value)? recording,
    TResult? Function(_RecordingPaused value)? paused,
    TResult? Function(_RecordingStopped value)? stopped,
    TResult? Function(_RecordingCancelled value)? cancelled,
  }) {
    return cancelled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RecordingIdle value)? idle,
    TResult Function(_RecordingActive value)? recording,
    TResult Function(_RecordingPaused value)? paused,
    TResult Function(_RecordingStopped value)? stopped,
    TResult Function(_RecordingCancelled value)? cancelled,
    required TResult orElse(),
  }) {
    if (cancelled != null) {
      return cancelled(this);
    }
    return orElse();
  }
}

abstract class _RecordingCancelled implements RecordingState {
  const factory _RecordingCancelled() = _$RecordingCancelledImpl;
}
