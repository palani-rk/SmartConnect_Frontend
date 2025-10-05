import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/voice_input_models.dart';
import '../../../../core/services/audio_recording_service.dart';
import '../../../../core/services/speech_transcription_service.dart';
import 'messaging_provider.dart';

part 'voice_input_provider.g.dart';

// Audio recording service provider
@Riverpod(keepAlive: true)
AudioRecordingService audioRecordingService(AudioRecordingServiceRef ref) {
  final service = AudioRecordingService();
  ref.onDispose(() => service.dispose());
  return service;
}

// Speech transcription service provider
@riverpod
SpeechTranscriptionService speechTranscriptionService(SpeechTranscriptionServiceRef ref) {
  final service = SpeechTranscriptionService();
  ref.onDispose(() => service.dispose());
  return service;
}

// Main voice input provider
@riverpod
class VoiceInput extends _$VoiceInput {
  StreamSubscription? _recordingSubscription;
  String? _currentAudioPath;
  
  @override
  VoiceInputState build(String channelId) {
    ref.onDispose(() {
      _recordingSubscription?.cancel();
      _cleanup();
    });
    
    return const VoiceInputState.idle();
  }
  
  Future<void> startRecording() async {
    try {
      print('🎵 VoiceInputProvider: startRecording called');
      print('🎵 VoiceInputProvider: Platform - kIsWeb: $kIsWeb');
      state = const VoiceInputState.recordingRequested();
      
      final audioService = ref.read(audioRecordingServiceProvider);
      
      print('🎵 VoiceInputProvider: Initializing audio service...');
      await audioService.initialize();
      
      print('🎵 VoiceInputProvider: Starting recording...');
      final audioPath = await audioService.startRecording();
      _currentAudioPath = audioPath;
      print('🎵 VoiceInputProvider: Audio path: $audioPath');
      
      // Listen to recording state changes
      print('🎵 VoiceInputProvider: Setting up state stream listener...');
      _recordingSubscription?.cancel();
      _recordingSubscription = audioService.stateStream.listen((recordingState) {
        _handleRecordingState(recordingState, audioPath);
      });
      
      print('✅ VoiceInputProvider: Recording setup complete');
    } catch (e) {
      print('❌ VoiceInputProvider: Start recording failed - $e');
      print('❌ VoiceInputProvider: Error type: ${e.runtimeType}');
      _handleError('Failed to start recording', e);
    }
  }
  
  void _handleRecordingState(RecordingState recordingState, String audioPath) {
    recordingState.when(
      idle: () {
        // Recording service idle - shouldn't happen during active recording
      },
      recording: (duration, waveformData, amplitude) {
        state = VoiceInputState.recording(
          duration: duration,
          waveformData: waveformData,
          amplitude: amplitude,
          audioPath: audioPath,
        );
      },
      paused: (duration, waveformData) {
        state = VoiceInputState.recordingPaused(
          duration: duration,
          waveformData: waveformData,
          audioPath: audioPath,
        );
      },
      stopped: (duration, waveformData) {
        state = VoiceInputState.recordingComplete(
          audioPath: audioPath,
          duration: duration,
          waveformData: waveformData,
        );
      },
      cancelled: () {
        _cleanup();
        state = const VoiceInputState.idle();
      },
    );
  }
  
  Future<void> stopRecording() async {
    try {
      // Immediately update state to prevent multiple button presses
      state = const VoiceInputState.recordingRequested();
      
      final audioService = ref.read(audioRecordingServiceProvider);
      await audioService.stopRecording();
      
      // State will be updated via the stream listener
    } catch (e) {
      _handleError('Failed to stop recording', e);
    }
  }
  
  Future<void> pauseRecording() async {
    try {
      final audioService = ref.read(audioRecordingServiceProvider);
      await audioService.pauseRecording();
      
      // State will be updated via the stream listener
    } catch (e) {
      _handleError('Failed to pause recording', e);
    }
  }
  
  Future<void> resumeRecording() async {
    try {
      final audioService = ref.read(audioRecordingServiceProvider);
      await audioService.resumeRecording();
      
      // State will be updated via the stream listener
    } catch (e) {
      _handleError('Failed to resume recording', e);
    }
  }
  
  Future<void> cancelRecording() async {
    try {
      final audioService = ref.read(audioRecordingServiceProvider);
      await audioService.cancelRecording();
      
      _cleanup();
      state = const VoiceInputState.idle();
    } catch (e) {
      _handleError('Failed to cancel recording', e);
    }
  }
  
  Future<void> transcribeAudio({String? languageCode}) async {
    final currentState = state;
    
    currentState.maybeWhen(
      recordingComplete: (audioPath, duration, waveformData) async {
        try {
          state = VoiceInputState.transcribing(
            audioPath: audioPath,
            duration: duration,
            waveformData: waveformData,
          );
          
          final transcriptionService = ref.read(speechTranscriptionServiceProvider);
          
          // Initialize transcription service
          await transcriptionService.initialize();
          
          // Transcribe the audio file
          final result = await transcriptionService.transcribeFromFile(
            audioPath,
            languageCode: languageCode,
          );
          
          state = VoiceInputState.transcriptionComplete(
            audioPath: audioPath,
            transcription: result.text,
            confidence: result.confidence,
            duration: duration,
            waveformData: waveformData,
          );
          
        } catch (e) {
          _handleTranscriptionError('Transcription failed', e, currentState);
        }
      },
      orElse: () {
        _handleError('Cannot transcribe: no recording available', null);
      },
    );
  }
  
  void retryTranscription({String? languageCode}) {
    final currentState = state;
    
    currentState.maybeWhen(
      error: (message, errorType, audioPath, duration, waveformData) {
        if (audioPath != null && duration != null && waveformData != null) {
          // Restore to recording complete state and retry
          state = VoiceInputState.recordingComplete(
            audioPath: audioPath,
            duration: duration,
            waveformData: waveformData,
          );
          
          transcribeAudio(languageCode: languageCode);
        }
      },
      orElse: () {},
    );
  }
  
  void useTranscribedText() {
    final currentState = state;
    
    currentState.maybeWhen(
      transcriptionComplete: (audioPath, transcription, confidence, duration, waveformData) {
        // Update the message input with transcribed text
        ref.read(messageInputProvider.notifier).updateText(transcription);
        
        // Clean up and return to idle state
        _cleanup();
        state = const VoiceInputState.idle();
      },
      orElse: () {},
    );
  }
  
  void keepAudioOnly() {
    final currentState = state;
    
    currentState.maybeWhen(
      error: (message, errorType, audioPath, duration, waveformData) {
        if (audioPath != null) {
          // TODO: Implement audio attachment functionality
          // For now, just return to idle
          _cleanup();
          state = const VoiceInputState.idle();
        }
      },
      orElse: () {},
    );
  }
  
  void resetToIdle() {
    _cleanup();
    state = const VoiceInputState.idle();
  }
  
  void _handleError(String message, dynamic error) {
    print('🚨 VoiceInputProvider: Handling error - $message');
    print('🚨 VoiceInputProvider: Error details: $error');
    print('🚨 VoiceInputProvider: Error type: ${error.runtimeType}');
    
    VoiceInputError errorType = VoiceInputError.platformError;
    
    if (error is AudioRecordingException) {
      print('🚨 VoiceInputProvider: AudioRecordingException - ${error.errorType}');
      switch (error.errorType) {
        case AudioRecordingError.permissionDenied:
          errorType = VoiceInputError.permissionDenied;
          break;
        case AudioRecordingError.deviceNotSupported:
          errorType = VoiceInputError.deviceNotSupported;
          break;
        case AudioRecordingError.recordingFailed:
          errorType = VoiceInputError.recordingFailed;
          break;
        default:
          errorType = VoiceInputError.platformError;
      }
    } else if (error is TranscriptionException) {
      errorType = VoiceInputError.transcriptionFailed;
    }
    
    print('🚨 VoiceInputProvider: Setting error state with type: $errorType');
    state = VoiceInputState.error(
      message: message,
      errorType: errorType,
      audioPath: _currentAudioPath,
    );
  }
  
  void _handleTranscriptionError(String message, dynamic error, VoiceInputState previousState) {
    previousState.maybeWhen(
      recordingComplete: (audioPath, duration, waveformData) {
        state = VoiceInputState.error(
          message: message,
          errorType: VoiceInputError.transcriptionFailed,
          audioPath: audioPath,
          duration: duration,
          waveformData: waveformData,
        );
      },
      transcribing: (audioPath, duration, waveformData) {
        state = VoiceInputState.error(
          message: message,
          errorType: VoiceInputError.transcriptionFailed,
          audioPath: audioPath,
          duration: duration,
          waveformData: waveformData,
        );
      },
      orElse: () {
        _handleError(message, error);
      },
    );
  }
  
  void _cleanup() {
    _recordingSubscription?.cancel();
    _recordingSubscription = null;
    
    // Clean up temporary audio file
    if (_currentAudioPath != null) {
      try {
        final file = File(_currentAudioPath!);
        if (file.existsSync()) {
          file.deleteSync();
        }
      } catch (e) {
        // Ignore cleanup errors
      }
      _currentAudioPath = null;
    }
  }
}

// Current selected language provider
@riverpod
class SelectedLanguage extends _$SelectedLanguage {
  @override
  String build() {
    return 'en-US'; // Default language
  }
  
  void setLanguage(String languageCode) {
    state = languageCode;
  }
}

// Available languages provider
@riverpod
Future<List<LanguageConfig>> availableLanguages(AvailableLanguagesRef ref) async {
  final transcriptionService = ref.watch(speechTranscriptionServiceProvider);
  
  try {
    await transcriptionService.initialize();
    return await transcriptionService.getAvailableLanguages();
  } catch (e) {
    // Return static language list if dynamic detection fails
    return LanguageSupport.getAvailableLanguages();
  }
}