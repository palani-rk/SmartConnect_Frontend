import 'package:freezed_annotation/freezed_annotation.dart';

part 'real_time_speech_models.freezed.dart';

@freezed
class RealTimeSpeechState with _$RealTimeSpeechState {
  const factory RealTimeSpeechState.idle() = _RealTimeSpeechIdle;
  
  const factory RealTimeSpeechState.listening({
    required String currentText,
    required bool isListening,
    required double confidence,
    required Duration duration,
    required List<double> waveformData,
  }) = _RealTimeSpeechListening;
  
  const factory RealTimeSpeechState.completed({
    required String finalText,
    required double confidence,
    required Duration duration,
  }) = _RealTimeSpeechCompleted;
  
  const factory RealTimeSpeechState.error({
    required String message,
    required RealTimeSpeechError errorType,
  }) = _RealTimeSpeechError;
}

enum RealTimeSpeechError {
  permissionDenied,
  notAvailable,
  networkRequired,
  languageUnavailable,
  recognitionFailed,
}

@freezed
class RealTimeSpeechResult with _$RealTimeSpeechResult {
  const factory RealTimeSpeechResult({
    required String text,
    required double confidence,
    required bool isFinal,
    required Duration duration,
  }) = _RealTimeSpeechResult;
}

class RealTimeSpeechException implements Exception {
  final String message;
  final RealTimeSpeechError? errorType;
  
  const RealTimeSpeechException(this.message, [this.errorType]);
  
  @override
  String toString() => 'RealTimeSpeechException: $message';
}