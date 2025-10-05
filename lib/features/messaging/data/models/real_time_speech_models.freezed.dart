// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'real_time_speech_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$RealTimeSpeechState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    listening,
    required TResult Function(
      String finalText,
      double confidence,
      Duration duration,
    )
    completed,
    required TResult Function(String message, RealTimeSpeechError errorType)
    error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult? Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult? Function(String message, RealTimeSpeechError errorType)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult Function(String message, RealTimeSpeechError errorType)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RealTimeSpeechIdle value) idle,
    required TResult Function(_RealTimeSpeechListening value) listening,
    required TResult Function(_RealTimeSpeechCompleted value) completed,
    required TResult Function(_RealTimeSpeechError value) error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RealTimeSpeechIdle value)? idle,
    TResult? Function(_RealTimeSpeechListening value)? listening,
    TResult? Function(_RealTimeSpeechCompleted value)? completed,
    TResult? Function(_RealTimeSpeechError value)? error,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RealTimeSpeechIdle value)? idle,
    TResult Function(_RealTimeSpeechListening value)? listening,
    TResult Function(_RealTimeSpeechCompleted value)? completed,
    TResult Function(_RealTimeSpeechError value)? error,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RealTimeSpeechStateCopyWith<$Res> {
  factory $RealTimeSpeechStateCopyWith(
    RealTimeSpeechState value,
    $Res Function(RealTimeSpeechState) then,
  ) = _$RealTimeSpeechStateCopyWithImpl<$Res, RealTimeSpeechState>;
}

/// @nodoc
class _$RealTimeSpeechStateCopyWithImpl<$Res, $Val extends RealTimeSpeechState>
    implements $RealTimeSpeechStateCopyWith<$Res> {
  _$RealTimeSpeechStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$RealTimeSpeechIdleImplCopyWith<$Res> {
  factory _$$RealTimeSpeechIdleImplCopyWith(
    _$RealTimeSpeechIdleImpl value,
    $Res Function(_$RealTimeSpeechIdleImpl) then,
  ) = __$$RealTimeSpeechIdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RealTimeSpeechIdleImplCopyWithImpl<$Res>
    extends _$RealTimeSpeechStateCopyWithImpl<$Res, _$RealTimeSpeechIdleImpl>
    implements _$$RealTimeSpeechIdleImplCopyWith<$Res> {
  __$$RealTimeSpeechIdleImplCopyWithImpl(
    _$RealTimeSpeechIdleImpl _value,
    $Res Function(_$RealTimeSpeechIdleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RealTimeSpeechIdleImpl implements _RealTimeSpeechIdle {
  const _$RealTimeSpeechIdleImpl();

  @override
  String toString() {
    return 'RealTimeSpeechState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RealTimeSpeechIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    listening,
    required TResult Function(
      String finalText,
      double confidence,
      Duration duration,
    )
    completed,
    required TResult Function(String message, RealTimeSpeechError errorType)
    error,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult? Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult? Function(String message, RealTimeSpeechError errorType)? error,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult Function(String message, RealTimeSpeechError errorType)? error,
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
    required TResult Function(_RealTimeSpeechIdle value) idle,
    required TResult Function(_RealTimeSpeechListening value) listening,
    required TResult Function(_RealTimeSpeechCompleted value) completed,
    required TResult Function(_RealTimeSpeechError value) error,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RealTimeSpeechIdle value)? idle,
    TResult? Function(_RealTimeSpeechListening value)? listening,
    TResult? Function(_RealTimeSpeechCompleted value)? completed,
    TResult? Function(_RealTimeSpeechError value)? error,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RealTimeSpeechIdle value)? idle,
    TResult Function(_RealTimeSpeechListening value)? listening,
    TResult Function(_RealTimeSpeechCompleted value)? completed,
    TResult Function(_RealTimeSpeechError value)? error,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class _RealTimeSpeechIdle implements RealTimeSpeechState {
  const factory _RealTimeSpeechIdle() = _$RealTimeSpeechIdleImpl;
}

/// @nodoc
abstract class _$$RealTimeSpeechListeningImplCopyWith<$Res> {
  factory _$$RealTimeSpeechListeningImplCopyWith(
    _$RealTimeSpeechListeningImpl value,
    $Res Function(_$RealTimeSpeechListeningImpl) then,
  ) = __$$RealTimeSpeechListeningImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String currentText,
    bool isListening,
    double confidence,
    Duration duration,
    List<double> waveformData,
  });
}

/// @nodoc
class __$$RealTimeSpeechListeningImplCopyWithImpl<$Res>
    extends
        _$RealTimeSpeechStateCopyWithImpl<$Res, _$RealTimeSpeechListeningImpl>
    implements _$$RealTimeSpeechListeningImplCopyWith<$Res> {
  __$$RealTimeSpeechListeningImplCopyWithImpl(
    _$RealTimeSpeechListeningImpl _value,
    $Res Function(_$RealTimeSpeechListeningImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentText = null,
    Object? isListening = null,
    Object? confidence = null,
    Object? duration = null,
    Object? waveformData = null,
  }) {
    return _then(
      _$RealTimeSpeechListeningImpl(
        currentText: null == currentText
            ? _value.currentText
            : currentText // ignore: cast_nullable_to_non_nullable
                  as String,
        isListening: null == isListening
            ? _value.isListening
            : isListening // ignore: cast_nullable_to_non_nullable
                  as bool,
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

class _$RealTimeSpeechListeningImpl implements _RealTimeSpeechListening {
  const _$RealTimeSpeechListeningImpl({
    required this.currentText,
    required this.isListening,
    required this.confidence,
    required this.duration,
    required final List<double> waveformData,
  }) : _waveformData = waveformData;

  @override
  final String currentText;
  @override
  final bool isListening;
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
    return 'RealTimeSpeechState.listening(currentText: $currentText, isListening: $isListening, confidence: $confidence, duration: $duration, waveformData: $waveformData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RealTimeSpeechListeningImpl &&
            (identical(other.currentText, currentText) ||
                other.currentText == currentText) &&
            (identical(other.isListening, isListening) ||
                other.isListening == isListening) &&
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
    currentText,
    isListening,
    confidence,
    duration,
    const DeepCollectionEquality().hash(_waveformData),
  );

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RealTimeSpeechListeningImplCopyWith<_$RealTimeSpeechListeningImpl>
  get copyWith =>
      __$$RealTimeSpeechListeningImplCopyWithImpl<
        _$RealTimeSpeechListeningImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    listening,
    required TResult Function(
      String finalText,
      double confidence,
      Duration duration,
    )
    completed,
    required TResult Function(String message, RealTimeSpeechError errorType)
    error,
  }) {
    return listening(
      currentText,
      isListening,
      confidence,
      duration,
      waveformData,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult? Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult? Function(String message, RealTimeSpeechError errorType)? error,
  }) {
    return listening?.call(
      currentText,
      isListening,
      confidence,
      duration,
      waveformData,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult Function(String message, RealTimeSpeechError errorType)? error,
    required TResult orElse(),
  }) {
    if (listening != null) {
      return listening(
        currentText,
        isListening,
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
    required TResult Function(_RealTimeSpeechIdle value) idle,
    required TResult Function(_RealTimeSpeechListening value) listening,
    required TResult Function(_RealTimeSpeechCompleted value) completed,
    required TResult Function(_RealTimeSpeechError value) error,
  }) {
    return listening(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RealTimeSpeechIdle value)? idle,
    TResult? Function(_RealTimeSpeechListening value)? listening,
    TResult? Function(_RealTimeSpeechCompleted value)? completed,
    TResult? Function(_RealTimeSpeechError value)? error,
  }) {
    return listening?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RealTimeSpeechIdle value)? idle,
    TResult Function(_RealTimeSpeechListening value)? listening,
    TResult Function(_RealTimeSpeechCompleted value)? completed,
    TResult Function(_RealTimeSpeechError value)? error,
    required TResult orElse(),
  }) {
    if (listening != null) {
      return listening(this);
    }
    return orElse();
  }
}

abstract class _RealTimeSpeechListening implements RealTimeSpeechState {
  const factory _RealTimeSpeechListening({
    required final String currentText,
    required final bool isListening,
    required final double confidence,
    required final Duration duration,
    required final List<double> waveformData,
  }) = _$RealTimeSpeechListeningImpl;

  String get currentText;
  bool get isListening;
  double get confidence;
  Duration get duration;
  List<double> get waveformData;

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RealTimeSpeechListeningImplCopyWith<_$RealTimeSpeechListeningImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RealTimeSpeechCompletedImplCopyWith<$Res> {
  factory _$$RealTimeSpeechCompletedImplCopyWith(
    _$RealTimeSpeechCompletedImpl value,
    $Res Function(_$RealTimeSpeechCompletedImpl) then,
  ) = __$$RealTimeSpeechCompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String finalText, double confidence, Duration duration});
}

/// @nodoc
class __$$RealTimeSpeechCompletedImplCopyWithImpl<$Res>
    extends
        _$RealTimeSpeechStateCopyWithImpl<$Res, _$RealTimeSpeechCompletedImpl>
    implements _$$RealTimeSpeechCompletedImplCopyWith<$Res> {
  __$$RealTimeSpeechCompletedImplCopyWithImpl(
    _$RealTimeSpeechCompletedImpl _value,
    $Res Function(_$RealTimeSpeechCompletedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? finalText = null,
    Object? confidence = null,
    Object? duration = null,
  }) {
    return _then(
      _$RealTimeSpeechCompletedImpl(
        finalText: null == finalText
            ? _value.finalText
            : finalText // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}

/// @nodoc

class _$RealTimeSpeechCompletedImpl implements _RealTimeSpeechCompleted {
  const _$RealTimeSpeechCompletedImpl({
    required this.finalText,
    required this.confidence,
    required this.duration,
  });

  @override
  final String finalText;
  @override
  final double confidence;
  @override
  final Duration duration;

  @override
  String toString() {
    return 'RealTimeSpeechState.completed(finalText: $finalText, confidence: $confidence, duration: $duration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RealTimeSpeechCompletedImpl &&
            (identical(other.finalText, finalText) ||
                other.finalText == finalText) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @override
  int get hashCode => Object.hash(runtimeType, finalText, confidence, duration);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RealTimeSpeechCompletedImplCopyWith<_$RealTimeSpeechCompletedImpl>
  get copyWith =>
      __$$RealTimeSpeechCompletedImplCopyWithImpl<
        _$RealTimeSpeechCompletedImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    listening,
    required TResult Function(
      String finalText,
      double confidence,
      Duration duration,
    )
    completed,
    required TResult Function(String message, RealTimeSpeechError errorType)
    error,
  }) {
    return completed(finalText, confidence, duration);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult? Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult? Function(String message, RealTimeSpeechError errorType)? error,
  }) {
    return completed?.call(finalText, confidence, duration);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult Function(String message, RealTimeSpeechError errorType)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(finalText, confidence, duration);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RealTimeSpeechIdle value) idle,
    required TResult Function(_RealTimeSpeechListening value) listening,
    required TResult Function(_RealTimeSpeechCompleted value) completed,
    required TResult Function(_RealTimeSpeechError value) error,
  }) {
    return completed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RealTimeSpeechIdle value)? idle,
    TResult? Function(_RealTimeSpeechListening value)? listening,
    TResult? Function(_RealTimeSpeechCompleted value)? completed,
    TResult? Function(_RealTimeSpeechError value)? error,
  }) {
    return completed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RealTimeSpeechIdle value)? idle,
    TResult Function(_RealTimeSpeechListening value)? listening,
    TResult Function(_RealTimeSpeechCompleted value)? completed,
    TResult Function(_RealTimeSpeechError value)? error,
    required TResult orElse(),
  }) {
    if (completed != null) {
      return completed(this);
    }
    return orElse();
  }
}

abstract class _RealTimeSpeechCompleted implements RealTimeSpeechState {
  const factory _RealTimeSpeechCompleted({
    required final String finalText,
    required final double confidence,
    required final Duration duration,
  }) = _$RealTimeSpeechCompletedImpl;

  String get finalText;
  double get confidence;
  Duration get duration;

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RealTimeSpeechCompletedImplCopyWith<_$RealTimeSpeechCompletedImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RealTimeSpeechErrorImplCopyWith<$Res> {
  factory _$$RealTimeSpeechErrorImplCopyWith(
    _$RealTimeSpeechErrorImpl value,
    $Res Function(_$RealTimeSpeechErrorImpl) then,
  ) = __$$RealTimeSpeechErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, RealTimeSpeechError errorType});
}

/// @nodoc
class __$$RealTimeSpeechErrorImplCopyWithImpl<$Res>
    extends _$RealTimeSpeechStateCopyWithImpl<$Res, _$RealTimeSpeechErrorImpl>
    implements _$$RealTimeSpeechErrorImplCopyWith<$Res> {
  __$$RealTimeSpeechErrorImplCopyWithImpl(
    _$RealTimeSpeechErrorImpl _value,
    $Res Function(_$RealTimeSpeechErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? errorType = null}) {
    return _then(
      _$RealTimeSpeechErrorImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        errorType: null == errorType
            ? _value.errorType
            : errorType // ignore: cast_nullable_to_non_nullable
                  as RealTimeSpeechError,
      ),
    );
  }
}

/// @nodoc

class _$RealTimeSpeechErrorImpl implements _RealTimeSpeechError {
  const _$RealTimeSpeechErrorImpl({
    required this.message,
    required this.errorType,
  });

  @override
  final String message;
  @override
  final RealTimeSpeechError errorType;

  @override
  String toString() {
    return 'RealTimeSpeechState.error(message: $message, errorType: $errorType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RealTimeSpeechErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.errorType, errorType) ||
                other.errorType == errorType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, errorType);

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RealTimeSpeechErrorImplCopyWith<_$RealTimeSpeechErrorImpl> get copyWith =>
      __$$RealTimeSpeechErrorImplCopyWithImpl<_$RealTimeSpeechErrorImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )
    listening,
    required TResult Function(
      String finalText,
      double confidence,
      Duration duration,
    )
    completed,
    required TResult Function(String message, RealTimeSpeechError errorType)
    error,
  }) {
    return error(message, errorType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult? Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult? Function(String message, RealTimeSpeechError errorType)? error,
  }) {
    return error?.call(message, errorType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(
      String currentText,
      bool isListening,
      double confidence,
      Duration duration,
      List<double> waveformData,
    )?
    listening,
    TResult Function(String finalText, double confidence, Duration duration)?
    completed,
    TResult Function(String message, RealTimeSpeechError errorType)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, errorType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_RealTimeSpeechIdle value) idle,
    required TResult Function(_RealTimeSpeechListening value) listening,
    required TResult Function(_RealTimeSpeechCompleted value) completed,
    required TResult Function(_RealTimeSpeechError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_RealTimeSpeechIdle value)? idle,
    TResult? Function(_RealTimeSpeechListening value)? listening,
    TResult? Function(_RealTimeSpeechCompleted value)? completed,
    TResult? Function(_RealTimeSpeechError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_RealTimeSpeechIdle value)? idle,
    TResult Function(_RealTimeSpeechListening value)? listening,
    TResult Function(_RealTimeSpeechCompleted value)? completed,
    TResult Function(_RealTimeSpeechError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _RealTimeSpeechError implements RealTimeSpeechState {
  const factory _RealTimeSpeechError({
    required final String message,
    required final RealTimeSpeechError errorType,
  }) = _$RealTimeSpeechErrorImpl;

  String get message;
  RealTimeSpeechError get errorType;

  /// Create a copy of RealTimeSpeechState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RealTimeSpeechErrorImplCopyWith<_$RealTimeSpeechErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RealTimeSpeechResult {
  String get text => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  bool get isFinal => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;

  /// Create a copy of RealTimeSpeechResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RealTimeSpeechResultCopyWith<RealTimeSpeechResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RealTimeSpeechResultCopyWith<$Res> {
  factory $RealTimeSpeechResultCopyWith(
    RealTimeSpeechResult value,
    $Res Function(RealTimeSpeechResult) then,
  ) = _$RealTimeSpeechResultCopyWithImpl<$Res, RealTimeSpeechResult>;
  @useResult
  $Res call({String text, double confidence, bool isFinal, Duration duration});
}

/// @nodoc
class _$RealTimeSpeechResultCopyWithImpl<
  $Res,
  $Val extends RealTimeSpeechResult
>
    implements $RealTimeSpeechResultCopyWith<$Res> {
  _$RealTimeSpeechResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RealTimeSpeechResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = null,
    Object? isFinal = null,
    Object? duration = null,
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
            isFinal: null == isFinal
                ? _value.isFinal
                : isFinal // ignore: cast_nullable_to_non_nullable
                      as bool,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as Duration,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RealTimeSpeechResultImplCopyWith<$Res>
    implements $RealTimeSpeechResultCopyWith<$Res> {
  factory _$$RealTimeSpeechResultImplCopyWith(
    _$RealTimeSpeechResultImpl value,
    $Res Function(_$RealTimeSpeechResultImpl) then,
  ) = __$$RealTimeSpeechResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, double confidence, bool isFinal, Duration duration});
}

/// @nodoc
class __$$RealTimeSpeechResultImplCopyWithImpl<$Res>
    extends _$RealTimeSpeechResultCopyWithImpl<$Res, _$RealTimeSpeechResultImpl>
    implements _$$RealTimeSpeechResultImplCopyWith<$Res> {
  __$$RealTimeSpeechResultImplCopyWithImpl(
    _$RealTimeSpeechResultImpl _value,
    $Res Function(_$RealTimeSpeechResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RealTimeSpeechResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? confidence = null,
    Object? isFinal = null,
    Object? duration = null,
  }) {
    return _then(
      _$RealTimeSpeechResultImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        isFinal: null == isFinal
            ? _value.isFinal
            : isFinal // ignore: cast_nullable_to_non_nullable
                  as bool,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}

/// @nodoc

class _$RealTimeSpeechResultImpl implements _RealTimeSpeechResult {
  const _$RealTimeSpeechResultImpl({
    required this.text,
    required this.confidence,
    required this.isFinal,
    required this.duration,
  });

  @override
  final String text;
  @override
  final double confidence;
  @override
  final bool isFinal;
  @override
  final Duration duration;

  @override
  String toString() {
    return 'RealTimeSpeechResult(text: $text, confidence: $confidence, isFinal: $isFinal, duration: $duration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RealTimeSpeechResultImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.isFinal, isFinal) || other.isFinal == isFinal) &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, text, confidence, isFinal, duration);

  /// Create a copy of RealTimeSpeechResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RealTimeSpeechResultImplCopyWith<_$RealTimeSpeechResultImpl>
  get copyWith =>
      __$$RealTimeSpeechResultImplCopyWithImpl<_$RealTimeSpeechResultImpl>(
        this,
        _$identity,
      );
}

abstract class _RealTimeSpeechResult implements RealTimeSpeechResult {
  const factory _RealTimeSpeechResult({
    required final String text,
    required final double confidence,
    required final bool isFinal,
    required final Duration duration,
  }) = _$RealTimeSpeechResultImpl;

  @override
  String get text;
  @override
  double get confidence;
  @override
  bool get isFinal;
  @override
  Duration get duration;

  /// Create a copy of RealTimeSpeechResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RealTimeSpeechResultImplCopyWith<_$RealTimeSpeechResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}
