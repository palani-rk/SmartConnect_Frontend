import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_input_models.freezed.dart';

@freezed
class VoiceInputState with _$VoiceInputState {
  const factory VoiceInputState.idle() = _Idle;
  
  const factory VoiceInputState.recordingRequested() = _RecordingRequested;
  
  const factory VoiceInputState.recording({
    required Duration duration,
    required List<double> waveformData,
    required double amplitude,
    required String audioPath,
  }) = _Recording;
  
  const factory VoiceInputState.recordingPaused({
    required Duration duration,
    required List<double> waveformData,
    required String audioPath,
  }) = _RecordingPaused;
  
  const factory VoiceInputState.recordingComplete({
    required String audioPath,
    required Duration duration,
    required List<double> waveformData,
  }) = _RecordingComplete;
  
  const factory VoiceInputState.transcribing({
    required String audioPath,
    required Duration duration,
    required List<double> waveformData,
  }) = _Transcribing;
  
  const factory VoiceInputState.transcriptionComplete({
    required String audioPath,
    required String transcription,
    required double confidence,
    required Duration duration,
    required List<double> waveformData,
  }) = _TranscriptionComplete;
  
  const factory VoiceInputState.error({
    required String message,
    required VoiceInputError errorType,
    String? audioPath,
    Duration? duration,
    List<double>? waveformData,
  }) = _Error;
}

enum VoiceInputError {
  permissionDenied,
  deviceNotSupported,
  recordingFailed,
  transcriptionFailed,
  networkError,
  platformError,
}

@freezed
class TranscriptionResult with _$TranscriptionResult {
  const factory TranscriptionResult({
    required String text,
    required double confidence,
    required String language,
    required TranscriptionMethod method,
    List<TranscriptionSegment>? segments,
  }) = _TranscriptionResult;
}

enum TranscriptionMethod {
  device,
  cloud,
}

@freezed
class TranscriptionSegment with _$TranscriptionSegment {
  const factory TranscriptionSegment({
    required String text,
    required double startTime,
    required double endTime,
    required double confidence,
  }) = _TranscriptionSegment;
}

@freezed
class LanguageConfig with _$LanguageConfig {
  const factory LanguageConfig({
    required String code,
    required String displayName,
    required String flag,
    required bool deviceSupported,
    required bool whisperSupported,
  }) = _LanguageConfig;
}