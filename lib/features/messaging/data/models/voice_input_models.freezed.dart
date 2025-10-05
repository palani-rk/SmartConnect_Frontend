// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_input_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$VoiceInputState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VoiceInputStateCopyWith<$Res> {
  factory $VoiceInputStateCopyWith(
    VoiceInputState value,
    $Res Function(VoiceInputState) then,
  ) = _$VoiceInputStateCopyWithImpl<$Res, VoiceInputState>;
}

/// @nodoc
class _$VoiceInputStateCopyWithImpl<$Res, $Val extends VoiceInputState>
    implements $VoiceInputStateCopyWith<$Res> {
  _$VoiceInputStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$IdleImplCopyWith<$Res> {
  factory _$$IdleImplCopyWith(
    _$IdleImpl value,
    $Res Function(_$IdleImpl) then,
  ) = __$$IdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IdleImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$IdleImpl>
    implements _$$IdleImplCopyWith<$Res> {
  __$$IdleImplCopyWithImpl(_$IdleImpl _value, $Res Function(_$IdleImpl) _then)
    : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$IdleImpl implements _Idle {
  const _$IdleImpl();

  @override
  String toString() {
    return 'VoiceInputState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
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
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class _Idle implements VoiceInputState {
  const factory _Idle() = _$IdleImpl;
}

/// @nodoc
abstract class _$$RecordingRequestedImplCopyWith<$Res> {
  factory _$$RecordingRequestedImplCopyWith(
    _$RecordingRequestedImpl value,
    $Res Function(_$RecordingRequestedImpl) then,
  ) = __$$RecordingRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RecordingRequestedImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$RecordingRequestedImpl>
    implements _$$RecordingRequestedImplCopyWith<$Res> {
  __$$RecordingRequestedImplCopyWithImpl(
    _$RecordingRequestedImpl _value,
    $Res Function(_$RecordingRequestedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RecordingRequestedImpl implements _RecordingRequested {
  const _$RecordingRequestedImpl();

  @override
  String toString() {
    return 'VoiceInputState.recordingRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RecordingRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return recordingRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return recordingRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (recordingRequested != null) {
      return recordingRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return recordingRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return recordingRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (recordingRequested != null) {
      return recordingRequested(this);
    }
    return orElse();
  }
}

abstract class _RecordingRequested implements VoiceInputState {
  const factory _RecordingRequested() = _$RecordingRequestedImpl;
}

/// @nodoc
abstract class _$$RecordingImplCopyWith<$Res> {
  factory _$$RecordingImplCopyWith(
    _$RecordingImpl value,
    $Res Function(_$RecordingImpl) then,
  ) = __$$RecordingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    Duration duration,
    List<double> waveformData,
    double amplitude,
    String audioPath,
  });
}

/// @nodoc
class __$$RecordingImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$RecordingImpl>
    implements _$$RecordingImplCopyWith<$Res> {
  __$$RecordingImplCopyWithImpl(
    _$RecordingImpl _value,
    $Res Function(_$RecordingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? waveformData = null,
    Object? amplitude = null,
    Object? audioPath = null,
  }) {
    return _then(
      _$RecordingImpl(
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
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$RecordingImpl implements _Recording {
  const _$RecordingImpl({
    required this.duration,
    required final List<double> waveformData,
    required this.amplitude,
    required this.audioPath,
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
  final String audioPath;

  @override
  String toString() {
    return 'VoiceInputState.recording(duration: $duration, waveformData: $waveformData, amplitude: $amplitude, audioPath: $audioPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecordingImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other._waveformData,
              _waveformData,
            ) &&
            (identical(other.amplitude, amplitude) ||
                other.amplitude == amplitude) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
    amplitude,
    audioPath,
  );

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecordingImplCopyWith<_$RecordingImpl> get copyWith =>
      __$$RecordingImplCopyWithImpl<_$RecordingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return recording(duration, waveformData, amplitude, audioPath);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return recording?.call(duration, waveformData, amplitude, audioPath);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (recording != null) {
      return recording(duration, waveformData, amplitude, audioPath);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return recording(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return recording?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (recording != null) {
      return recording(this);
    }
    return orElse();
  }
}

abstract class _Recording implements VoiceInputState {
  const factory _Recording({
    required final Duration duration,
    required final List<double> waveformData,
    required final double amplitude,
    required final String audioPath,
  }) = _$RecordingImpl;

  Duration get duration;
  List<double> get waveformData;
  double get amplitude;
  String get audioPath;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingImplCopyWith<_$RecordingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RecordingPausedImplCopyWith<$Res> {
  factory _$$RecordingPausedImplCopyWith(
    _$RecordingPausedImpl value,
    $Res Function(_$RecordingPausedImpl) then,
  ) = __$$RecordingPausedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration, List<double> waveformData, String audioPath});
}

/// @nodoc
class __$$RecordingPausedImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$RecordingPausedImpl>
    implements _$$RecordingPausedImplCopyWith<$Res> {
  __$$RecordingPausedImplCopyWithImpl(
    _$RecordingPausedImpl _value,
    $Res Function(_$RecordingPausedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? waveformData = null,
    Object? audioPath = null,
  }) {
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
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$RecordingPausedImpl implements _RecordingPaused {
  const _$RecordingPausedImpl({
    required this.duration,
    required final List<double> waveformData,
    required this.audioPath,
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
  final String audioPath;

  @override
  String toString() {
    return 'VoiceInputState.recordingPaused(duration: $duration, waveformData: $waveformData, audioPath: $audioPath)';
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
            ) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
    audioPath,
  );

  /// Create a copy of VoiceInputState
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
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return recordingPaused(duration, waveformData, audioPath);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return recordingPaused?.call(duration, waveformData, audioPath);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (recordingPaused != null) {
      return recordingPaused(duration, waveformData, audioPath);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return recordingPaused(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return recordingPaused?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (recordingPaused != null) {
      return recordingPaused(this);
    }
    return orElse();
  }
}

abstract class _RecordingPaused implements VoiceInputState {
  const factory _RecordingPaused({
    required final Duration duration,
    required final List<double> waveformData,
    required final String audioPath,
  }) = _$RecordingPausedImpl;

  Duration get duration;
  List<double> get waveformData;
  String get audioPath;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingPausedImplCopyWith<_$RecordingPausedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RecordingCompleteImplCopyWith<$Res> {
  factory _$$RecordingCompleteImplCopyWith(
    _$RecordingCompleteImpl value,
    $Res Function(_$RecordingCompleteImpl) then,
  ) = __$$RecordingCompleteImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String audioPath, Duration duration, List<double> waveformData});
}

/// @nodoc
class __$$RecordingCompleteImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$RecordingCompleteImpl>
    implements _$$RecordingCompleteImplCopyWith<$Res> {
  __$$RecordingCompleteImplCopyWithImpl(
    _$RecordingCompleteImpl _value,
    $Res Function(_$RecordingCompleteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audioPath = null,
    Object? duration = null,
    Object? waveformData = null,
  }) {
    return _then(
      _$RecordingCompleteImpl(
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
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

class _$RecordingCompleteImpl implements _RecordingComplete {
  const _$RecordingCompleteImpl({
    required this.audioPath,
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final String audioPath;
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
  String toString() {
    return 'VoiceInputState.recordingComplete(audioPath: $audioPath, duration: $duration, waveformData: $waveformData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecordingCompleteImpl &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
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
    audioPath,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecordingCompleteImplCopyWith<_$RecordingCompleteImpl> get copyWith =>
      __$$RecordingCompleteImplCopyWithImpl<_$RecordingCompleteImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return recordingComplete(audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return recordingComplete?.call(audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (recordingComplete != null) {
      return recordingComplete(audioPath, duration, waveformData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return recordingComplete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return recordingComplete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (recordingComplete != null) {
      return recordingComplete(this);
    }
    return orElse();
  }
}

abstract class _RecordingComplete implements VoiceInputState {
  const factory _RecordingComplete({
    required final String audioPath,
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$RecordingCompleteImpl;

  String get audioPath;
  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecordingCompleteImplCopyWith<_$RecordingCompleteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TranscribingImplCopyWith<$Res> {
  factory _$$TranscribingImplCopyWith(
    _$TranscribingImpl value,
    $Res Function(_$TranscribingImpl) then,
  ) = __$$TranscribingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String audioPath, Duration duration, List<double> waveformData});
}

/// @nodoc
class __$$TranscribingImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$TranscribingImpl>
    implements _$$TranscribingImplCopyWith<$Res> {
  __$$TranscribingImplCopyWithImpl(
    _$TranscribingImpl _value,
    $Res Function(_$TranscribingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audioPath = null,
    Object? duration = null,
    Object? waveformData = null,
  }) {
    return _then(
      _$TranscribingImpl(
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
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

class _$TranscribingImpl implements _Transcribing {
  const _$TranscribingImpl({
    required this.audioPath,
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final String audioPath;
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
  String toString() {
    return 'VoiceInputState.transcribing(audioPath: $audioPath, duration: $duration, waveformData: $waveformData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscribingImpl &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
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
    audioPath,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscribingImplCopyWith<_$TranscribingImpl> get copyWith =>
      __$$TranscribingImplCopyWithImpl<_$TranscribingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return transcribing(audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return transcribing?.call(audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (transcribing != null) {
      return transcribing(audioPath, duration, waveformData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return transcribing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return transcribing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (transcribing != null) {
      return transcribing(this);
    }
    return orElse();
  }
}

abstract class _Transcribing implements VoiceInputState {
  const factory _Transcribing({
    required final String audioPath,
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$TranscribingImpl;

  String get audioPath;
  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscribingImplCopyWith<_$TranscribingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TranscriptionCompleteImplCopyWith<$Res> {
  factory _$$TranscriptionCompleteImplCopyWith(
    _$TranscriptionCompleteImpl value,
    $Res Function(_$TranscriptionCompleteImpl) then,
  ) = __$$TranscriptionCompleteImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String audioPath,
    String transcription,
    double confidence,
    Duration duration,
    List<double> waveformData,
  });
}

/// @nodoc
class __$$TranscriptionCompleteImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$TranscriptionCompleteImpl>
    implements _$$TranscriptionCompleteImplCopyWith<$Res> {
  __$$TranscriptionCompleteImplCopyWithImpl(
    _$TranscriptionCompleteImpl _value,
    $Res Function(_$TranscriptionCompleteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audioPath = null,
    Object? transcription = null,
    Object? confidence = null,
    Object? duration = null,
    Object? waveformData = null,
  }) {
    return _then(
      _$TranscriptionCompleteImpl(
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
        transcription: null == transcription
            ? _value.transcription
            : transcription // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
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

class _$TranscriptionCompleteImpl implements _TranscriptionComplete {
  const _$TranscriptionCompleteImpl({
    required this.audioPath,
    required this.transcription,
    required this.confidence,
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final String audioPath;
  @override
  final String transcription;
  @override
  final double confidence;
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
  String toString() {
    return 'VoiceInputState.transcriptionComplete(audioPath: $audioPath, transcription: $transcription, confidence: $confidence, duration: $duration, waveformData: $waveformData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptionCompleteImpl &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
            (identical(other.transcription, transcription) ||
                other.transcription == transcription) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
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
    audioPath,
    transcription,
    confidence,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptionCompleteImplCopyWith<_$TranscriptionCompleteImpl>
  get copyWith =>
      __$$TranscriptionCompleteImplCopyWithImpl<_$TranscriptionCompleteImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return transcriptionComplete(
      audioPath,
      transcription,
      confidence,
      duration,
      waveformData,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return transcriptionComplete?.call(
      audioPath,
      transcription,
      confidence,
      duration,
      waveformData,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (transcriptionComplete != null) {
      return transcriptionComplete(
        audioPath,
        transcription,
        confidence,
        duration,
        waveformData,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return transcriptionComplete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return transcriptionComplete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (transcriptionComplete != null) {
      return transcriptionComplete(this);
    }
    return orElse();
  }
}

abstract class _TranscriptionComplete implements VoiceInputState {
  const factory _TranscriptionComplete({
    required final String audioPath,
    required final String transcription,
    required final double confidence,
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$TranscriptionCompleteImpl;

  String get audioPath;
  String get transcription;
  double get confidence;
  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptionCompleteImplCopyWith<_$TranscriptionCompleteImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
    _$ErrorImpl value,
    $Res Function(_$ErrorImpl) then,
  ) = __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String message,
    VoiceInputError errorType,
    String? audioPath,
    Duration? duration,
    List<double>? waveformData,
  });
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$VoiceInputStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
    _$ErrorImpl _value,
    $Res Function(_$ErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? errorType = null,
    Object? audioPath = freezed,
    Object? duration = freezed,
    Object? waveformData = freezed,
  }) {
    return _then(
      _$ErrorImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        errorType: null == errorType
            ? _value.errorType
            : errorType // ignore: cast_nullable_to_non_nullable
                  as VoiceInputError,
        audioPath: freezed == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        waveformData: freezed == waveformData
            ? _value._waveformData
            : waveformData // ignore: cast_nullable_to_non_nullable
                  as List<double>?,
      ),
    );
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl({
    required this.message,
    required this.errorType,
    this.audioPath,
    this.duration,
    final List<double>? waveformData,
  }) : _waveformData = waveformData;

  @override
  final String message;
  @override
  final VoiceInputError errorType;
  @override
  final String? audioPath;
  @override
  final Duration? duration;
  final List<double>? _waveformData;
  @override
  List<double>? get waveformData {
    final value = _waveformData;
    if (value == null) return null;
    if (_waveformData is EqualUnmodifiableListView) return _waveformData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'VoiceInputState.error(message: $message, errorType: $errorType, audioPath: $audioPath, duration: $duration, waveformData: $waveformData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorType, errorType) ||
                other.errorType == errorType) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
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
    message,
    errorType,
    audioPath,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() recordingRequested,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )
    recording,
    required TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )
    recordingPaused,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    recordingComplete,
    required TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )
    transcribing,
    required TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    transcriptionComplete,
    required TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )
    error,
  }) {
    return error(message, errorType, audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? recordingRequested,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult? Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult? Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult? Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult? Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
  }) {
    return error?.call(message, errorType, audioPath, duration, waveformData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? recordingRequested,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      double amplitude,
      String audioPath,
    )?
    recording,
    TResult Function(
      Duration duration,
      List<double> waveformData,
      String audioPath,
    )?
    recordingPaused,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    recordingComplete,
    TResult Function(
      String audioPath,
      Duration duration,
      List<double> waveformData,
    )?
    transcribing,
    TResult Function(
      String audioPath,
      String transcription,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    transcriptionComplete,
    TResult Function(
      String message,
      VoiceInputError errorType,
      String? audioPath,
      Duration? duration,
      List<double>? waveformData,
    )?
    error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, errorType, audioPath, duration, waveformData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Idle value) idle,
    required TResult Function(_RecordingRequested value) recordingRequested,
    required TResult Function(_Recording value) recording,
    required TResult Function(_RecordingPaused value) recordingPaused,
    required TResult Function(_RecordingComplete value) recordingComplete,
    required TResult Function(_Transcribing value) transcribing,
    required TResult Function(_TranscriptionComplete value)
    transcriptionComplete,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Idle value)? idle,
    TResult? Function(_RecordingRequested value)? recordingRequested,
    TResult? Function(_Recording value)? recording,
    TResult? Function(_RecordingPaused value)? recordingPaused,
    TResult? Function(_RecordingComplete value)? recordingComplete,
    TResult? Function(_Transcribing value)? transcribing,
    TResult? Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Idle value)? idle,
    TResult Function(_RecordingRequested value)? recordingRequested,
    TResult Function(_Recording value)? recording,
    TResult Function(_RecordingPaused value)? recordingPaused,
    TResult Function(_RecordingComplete value)? recordingComplete,
    TResult Function(_Transcribing value)? transcribing,
    TResult Function(_TranscriptionComplete value)? transcriptionComplete,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements VoiceInputState {
  const factory _Error({
    required final String message,
    required final VoiceInputError errorType,
    final String? audioPath,
    final Duration? duration,
    final List<double>? waveformData,
  }) = _$ErrorImpl;

  String get message;
  VoiceInputError get errorType;
  String? get audioPath;
  Duration? get duration;
  List<double>? get waveformData;

  /// Create a copy of VoiceInputState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TranscriptionResult {
  String get text => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  TranscriptionMethod get method => throw _privateConstructorUsedError;
  List<TranscriptionSegment>? get segments =>
      throw _privateConstructorUsedError;

  /// Create a copy of TranscriptionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TranscriptionResultCopyWith<TranscriptionResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranscriptionResultCopyWith<$Res> {
  factory $TranscriptionResultCopyWith(
    TranscriptionResult value,
    $Res Function(TranscriptionResult) then,
  ) = _$TranscriptionResultCopyWithImpl<$Res, TranscriptionResult>;
  @useResult
  $Res call({
    String text,
    double confidence,
    String language,
    TranscriptionMethod method,
    List<TranscriptionSegment>? segments,
  });
}

/// @nodoc
class _$TranscriptionResultCopyWithImpl<$Res, $Val extends TranscriptionResult>
    implements $TranscriptionResultCopyWith<$Res> {
  _$TranscriptionResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TranscriptionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = null,
    Object? language = null,
    Object? method = null,
    Object? segments = freezed,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
            language: null == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as TranscriptionMethod,
            segments: freezed == segments
                ? _value.segments
                : segments // ignore: cast_nullable_to_non_nullable
                      as List<TranscriptionSegment>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TranscriptionResultImplCopyWith<$Res>
    implements $TranscriptionResultCopyWith<$Res> {
  factory _$$TranscriptionResultImplCopyWith(
    _$TranscriptionResultImpl value,
    $Res Function(_$TranscriptionResultImpl) then,
  ) = __$$TranscriptionResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String text,
    double confidence,
    String language,
    TranscriptionMethod method,
    List<TranscriptionSegment>? segments,
  });
}

/// @nodoc
class __$$TranscriptionResultImplCopyWithImpl<$Res>
    extends _$TranscriptionResultCopyWithImpl<$Res, _$TranscriptionResultImpl>
    implements _$$TranscriptionResultImplCopyWith<$Res> {
  __$$TranscriptionResultImplCopyWithImpl(
    _$TranscriptionResultImpl _value,
    $Res Function(_$TranscriptionResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TranscriptionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = null,
    Object? language = null,
    Object? method = null,
    Object? segments = freezed,
  }) {
    return _then(
      _$TranscriptionResultImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        language: null == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as TranscriptionMethod,
        segments: freezed == segments
            ? _value._segments
            : segments // ignore: cast_nullable_to_non_nullable
                  as List<TranscriptionSegment>?,
      ),
    );
  }
}

/// @nodoc

class _$TranscriptionResultImpl implements _TranscriptionResult {
  const _$TranscriptionResultImpl({
    required this.text,
    required this.confidence,
    required this.language,
    required this.method,
    final List<TranscriptionSegment>? segments,
  }) : _segments = segments;

  @override
  final String text;
  @override
  final double confidence;
  @override
  final String language;
  @override
  final TranscriptionMethod method;
  final List<TranscriptionSegment>? _segments;
  @override
  List<TranscriptionSegment>? get segments {
    final value = _segments;
    if (value == null) return null;
    if (_segments is EqualUnmodifiableListView) return _segments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TranscriptionResult(text: $text, confidence: $confidence, language: $language, method: $method, segments: $segments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptionResultImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.method, method) || other.method == method) &&
            const DeepCollectionEquality().equals(other._segments, _segments));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    text,
    confidence,
    language,
    method,
    const DeepCollectionEquality().hash(_segments),
  );

  /// Create a copy of TranscriptionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptionResultImplCopyWith<_$TranscriptionResultImpl> get copyWith =>
      __$$TranscriptionResultImplCopyWithImpl<_$TranscriptionResultImpl>(
        this,
        _$identity,
      );
}

abstract class _TranscriptionResult implements TranscriptionResult {
  const factory _TranscriptionResult({
    required final String text,
    required final double confidence,
    required final String language,
    required final TranscriptionMethod method,
    final List<TranscriptionSegment>? segments,
  }) = _$TranscriptionResultImpl;

  @override
  String get text;
  @override
  double get confidence;
  @override
  String get language;
  @override
  TranscriptionMethod get method;
  @override
  List<TranscriptionSegment>? get segments;

  /// Create a copy of TranscriptionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptionResultImplCopyWith<_$TranscriptionResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TranscriptionSegment {
  String get text => throw _privateConstructorUsedError;
  double get startTime => throw _privateConstructorUsedError;
  double get endTime => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  /// Create a copy of TranscriptionSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TranscriptionSegmentCopyWith<TranscriptionSegment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TranscriptionSegmentCopyWith<$Res> {
  factory $TranscriptionSegmentCopyWith(
    TranscriptionSegment value,
    $Res Function(TranscriptionSegment) then,
  ) = _$TranscriptionSegmentCopyWithImpl<$Res, TranscriptionSegment>;
  @useResult
  $Res call({String text, double startTime, double endTime, double confidence});
}

/// @nodoc
class _$TranscriptionSegmentCopyWithImpl<
  $Res,
  $Val extends TranscriptionSegment
>
    implements $TranscriptionSegmentCopyWith<$Res> {
  _$TranscriptionSegmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TranscriptionSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? confidence = null,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as double,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as double,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TranscriptionSegmentImplCopyWith<$Res>
    implements $TranscriptionSegmentCopyWith<$Res> {
  factory _$$TranscriptionSegmentImplCopyWith(
    _$TranscriptionSegmentImpl value,
    $Res Function(_$TranscriptionSegmentImpl) then,
  ) = __$$TranscriptionSegmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, double startTime, double endTime, double confidence});
}

/// @nodoc
class __$$TranscriptionSegmentImplCopyWithImpl<$Res>
    extends _$TranscriptionSegmentCopyWithImpl<$Res, _$TranscriptionSegmentImpl>
    implements _$$TranscriptionSegmentImplCopyWith<$Res> {
  __$$TranscriptionSegmentImplCopyWithImpl(
    _$TranscriptionSegmentImpl _value,
    $Res Function(_$TranscriptionSegmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TranscriptionSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? confidence = null,
  }) {
    return _then(
      _$TranscriptionSegmentImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as double,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as double,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$TranscriptionSegmentImpl implements _TranscriptionSegment {
  const _$TranscriptionSegmentImpl({
    required this.text,
    required this.startTime,
    required this.endTime,
    required this.confidence,
  });

  @override
  final String text;
  @override
  final double startTime;
  @override
  final double endTime;
  @override
  final double confidence;

  @override
  String toString() {
    return 'TranscriptionSegment(text: $text, startTime: $startTime, endTime: $endTime, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TranscriptionSegmentImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, text, startTime, endTime, confidence);

  /// Create a copy of TranscriptionSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TranscriptionSegmentImplCopyWith<_$TranscriptionSegmentImpl>
  get copyWith =>
      __$$TranscriptionSegmentImplCopyWithImpl<_$TranscriptionSegmentImpl>(
        this,
        _$identity,
      );
}

abstract class _TranscriptionSegment implements TranscriptionSegment {
  const factory _TranscriptionSegment({
    required final String text,
    required final double startTime,
    required final double endTime,
    required final double confidence,
  }) = _$TranscriptionSegmentImpl;

  @override
  String get text;
  @override
  double get startTime;
  @override
  double get endTime;
  @override
  double get confidence;

  /// Create a copy of TranscriptionSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TranscriptionSegmentImplCopyWith<_$TranscriptionSegmentImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LanguageConfig {
  String get code => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String get flag => throw _privateConstructorUsedError;
  bool get deviceSupported => throw _privateConstructorUsedError;
  bool get whisperSupported => throw _privateConstructorUsedError;

  /// Create a copy of LanguageConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LanguageConfigCopyWith<LanguageConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LanguageConfigCopyWith<$Res> {
  factory $LanguageConfigCopyWith(
    LanguageConfig value,
    $Res Function(LanguageConfig) then,
  ) = _$LanguageConfigCopyWithImpl<$Res, LanguageConfig>;
  @useResult
  $Res call({
    String code,
    String displayName,
    String flag,
    bool deviceSupported,
    bool whisperSupported,
  });
}

/// @nodoc
class _$LanguageConfigCopyWithImpl<$Res, $Val extends LanguageConfig>
    implements $LanguageConfigCopyWith<$Res> {
  _$LanguageConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LanguageConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? displayName = null,
    Object? flag = null,
    Object? deviceSupported = null,
    Object? whisperSupported = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            flag: null == flag
                ? _value.flag
                : flag // ignore: cast_nullable_to_non_nullable
                      as String,
            deviceSupported: null == deviceSupported
                ? _value.deviceSupported
                : deviceSupported // ignore: cast_nullable_to_non_nullable
                      as bool,
            whisperSupported: null == whisperSupported
                ? _value.whisperSupported
                : whisperSupported // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LanguageConfigImplCopyWith<$Res>
    implements $LanguageConfigCopyWith<$Res> {
  factory _$$LanguageConfigImplCopyWith(
    _$LanguageConfigImpl value,
    $Res Function(_$LanguageConfigImpl) then,
  ) = __$$LanguageConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String displayName,
    String flag,
    bool deviceSupported,
    bool whisperSupported,
  });
}

/// @nodoc
class __$$LanguageConfigImplCopyWithImpl<$Res>
    extends _$LanguageConfigCopyWithImpl<$Res, _$LanguageConfigImpl>
    implements _$$LanguageConfigImplCopyWith<$Res> {
  __$$LanguageConfigImplCopyWithImpl(
    _$LanguageConfigImpl _value,
    $Res Function(_$LanguageConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LanguageConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? displayName = null,
    Object? flag = null,
    Object? deviceSupported = null,
    Object? whisperSupported = null,
  }) {
    return _then(
      _$LanguageConfigImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        flag: null == flag
            ? _value.flag
            : flag // ignore: cast_nullable_to_non_nullable
                  as String,
        deviceSupported: null == deviceSupported
            ? _value.deviceSupported
            : deviceSupported // ignore: cast_nullable_to_non_nullable
                  as bool,
        whisperSupported: null == whisperSupported
            ? _value.whisperSupported
            : whisperSupported // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$LanguageConfigImpl implements _LanguageConfig {
  const _$LanguageConfigImpl({
    required this.code,
    required this.displayName,
    required this.flag,
    required this.deviceSupported,
    required this.whisperSupported,
  });

  @override
  final String code;
  @override
  final String displayName;
  @override
  final String flag;
  @override
  final bool deviceSupported;
  @override
  final bool whisperSupported;

  @override
  String toString() {
    return 'LanguageConfig(code: $code, displayName: $displayName, flag: $flag, deviceSupported: $deviceSupported, whisperSupported: $whisperSupported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LanguageConfigImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.deviceSupported, deviceSupported) ||
                other.deviceSupported == deviceSupported) &&
            (identical(other.whisperSupported, whisperSupported) ||
                other.whisperSupported == whisperSupported));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    displayName,
    flag,
    deviceSupported,
    whisperSupported,
  );

  /// Create a copy of LanguageConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LanguageConfigImplCopyWith<_$LanguageConfigImpl> get copyWith =>
      __$$LanguageConfigImplCopyWithImpl<_$LanguageConfigImpl>(
        this,
        _$identity,
      );
}

abstract class _LanguageConfig implements LanguageConfig {
  const factory _LanguageConfig({
    required final String code,
    required final String displayName,
    required final String flag,
    required final bool deviceSupported,
    required final bool whisperSupported,
  }) = _$LanguageConfigImpl;

  @override
  String get code;
  @override
  String get displayName;
  @override
  String get flag;
  @override
  bool get deviceSupported;
  @override
  bool get whisperSupported;

  /// Create a copy of LanguageConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LanguageConfigImplCopyWith<_$LanguageConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
