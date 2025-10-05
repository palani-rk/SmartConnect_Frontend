import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Conditional imports for platform-specific functionality
import 'dart:io' if (dart.library.html) 'dart:html' as io;
import 'web_download_helper.dart' if (dart.library.io) 'mobile_download_helper.dart' as download_helper;

part 'audio_recording_service.freezed.dart';

class AudioRecordingService {
  AudioRecorder? _recorder;
  Timer? _durationTimer;
  Timer? _amplitudeTimer;
  StreamController<RecordingState>? _stateController;
  
  Duration _currentDuration = Duration.zero;
  final List<double> _waveformData = [];
  
  // Platform-optimized recording configurations
  static const RecordConfig _mobileConfig = RecordConfig(
    encoder: AudioEncoder.aacLc,
    bitRate: 128000,
    sampleRate: 44100,
    numChannels: 1,
  );
  
  static const RecordConfig _webConfig = RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: 44100,
    numChannels: 1,
  );
  
  Stream<RecordingState> get stateStream => _stateController?.stream ?? Stream.empty();
  
  Future<bool> initialize() async {
    try {
      print('🎤 AudioRecordingService: Starting initialization');
      print('🎤 AudioRecordingService: Platform - kIsWeb: $kIsWeb');
      
      // Clean up any existing recorder
      await _cleanupRecorder();
      
      // Create recorder instance
      _recorder = AudioRecorder();
      
      // Check permissions (works on all platforms)
      print('🎤 AudioRecordingService: Checking permissions...');
      if (!await _recorder!.hasPermission()) {
        print('❌ AudioRecordingService: Microphone permission denied');
        throw AudioRecordingException(
          'Microphone permission denied',
          AudioRecordingError.permissionDenied,
        );
      }
      
      print('✅ AudioRecordingService: Permissions granted');
      _stateController ??= StreamController<RecordingState>.broadcast();
      
      print('✅ AudioRecordingService: Initialization complete');
      return true;
    } catch (e) {
      print('❌ AudioRecordingService: Initialize failed - $e');
      throw AudioRecordingException('Failed to initialize audio recorder: $e');
    }
  }
  
  Future<String> startRecording() async {
    print('🎤 AudioRecordingService: startRecording called');
    
    try {
      if (_recorder == null) {
        throw AudioRecordingException(
          'Audio recorder not initialized. Call initialize() first.',
          AudioRecordingError.platformError,
        );
      }
      
      // Check if already recording
      print('🎤 AudioRecordingService: Checking recording status...');
      if (await _recorder!.isRecording()) {
        print('❌ AudioRecordingService: Recording already in progress');
        throw AudioRecordingException(
          'Recording already in progress',
          AudioRecordingError.recordingInProgress,
        );
      }
      
      // Generate file path
      print('🎤 AudioRecordingService: Setting up recording path...');
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      
      String path;
      RecordConfig config;
      
      if (kIsWeb) {
        // Web configuration
        path = 'voice_message_$timestamp.wav';
        config = _webConfig;
        print('🎤 AudioRecordingService: Web recording - path: $path');
      } else {
        // Mobile configuration
        final directory = await getTemporaryDirectory();
        path = '${directory.path}/voice_message_$timestamp.m4a';
        config = _mobileConfig;
        print('🎤 AudioRecordingService: Mobile recording - path: $path');
      }
      
      print('🎤 AudioRecordingService: Config - encoder: ${config.encoder}, sampleRate: ${config.sampleRate}');
      
      // Start recording
      await _recorder!.start(config, path: path);
      print('✅ AudioRecordingService: Recording started');
      
      // Initialize state
      _currentDuration = Duration.zero;
      _waveformData.clear();
      _startTimers();
      
      _stateController?.add(RecordingState.recording(
        duration: _currentDuration,
        waveformData: List.from(_waveformData),
        amplitude: 0.0,
      ));
      
      return path;
    } catch (e) {
      print('❌ AudioRecordingService: Start recording failed - $e');
      throw AudioRecordingException(
        'Failed to start recording: $e',
        AudioRecordingError.recordingFailed,
      );
    }
  }
  
  Future<void> stopRecording() async {
    try {
      print('🎤 AudioRecordingService: Stopping recording...');
      final path = await _recorder?.stop();
      _stopTimers();
      
      print('🎤 AudioRecordingService: Recording stopped, path: $path');
      
      if (path != null) {
        print('✅ AudioRecordingService: Recording saved to: $path');
        print('📊 AudioRecordingService: Duration: ${_currentDuration.inSeconds}s');
        
        // For web, force download the file for inspection
        if (kIsWeb) {
          try {
            print('🌐 AudioRecordingService: Creating download link for web file...');
            download_helper.downloadWebFile(path);
            print('📥 AudioRecordingService: Download triggered for web file');
          } catch (downloadError) {
            print('⚠️ AudioRecordingService: Download failed: $downloadError');
          }
        } else {
          // For mobile, check file size
          try {
            final file = io.File(path);
            if (await file.exists()) {
              final size = await file.length();
              print('📁 AudioRecordingService: Mobile file size: $size bytes');
              print('📁 AudioRecordingService: File exists at: $path');
            } else {
              print('⚠️ AudioRecordingService: Mobile file not found at: $path');
            }
          } catch (fileError) {
            print('⚠️ AudioRecordingService: Could not verify mobile file: $fileError');
          }
        }
      } else {
        print('❌ AudioRecordingService: No path returned from stop() - recording may have failed');
      }
      
      _stateController?.add(RecordingState.stopped(
        duration: _currentDuration,
        waveformData: List.from(_waveformData),
      ));
      
      print('✅ AudioRecordingService: Stop recording complete');
    } catch (e) {
      print('❌ AudioRecordingService: Stop recording failed: $e');
      throw AudioRecordingException(
        'Failed to stop recording: $e',
        AudioRecordingError.recordingFailed,
      );
    }
  }
  
  Future<void> pauseRecording() async {
    try {
      await _recorder?.pause();
      _stopTimers();
      
      _stateController?.add(RecordingState.paused(
        duration: _currentDuration,
        waveformData: List.from(_waveformData),
      ));
    } catch (e) {
      throw AudioRecordingException(
        'Failed to pause recording: $e',
        AudioRecordingError.recordingFailed,
      );
    }
  }
  
  Future<void> resumeRecording() async {
    try {
      await _recorder?.resume();
      _startTimers();
      
      _stateController?.add(RecordingState.recording(
        duration: _currentDuration,
        waveformData: List.from(_waveformData),
        amplitude: 0.0,
      ));
    } catch (e) {
      throw AudioRecordingException(
        'Failed to resume recording: $e',
        AudioRecordingError.recordingFailed,
      );
    }
  }
  
  Future<void> cancelRecording() async {
    try {
      if (_recorder != null && await _recorder!.isRecording()) {
        await _recorder!.stop();
      }
      _stopTimers();
      _currentDuration = Duration.zero;
      _waveformData.clear();
      
      _stateController?.add(const RecordingState.cancelled());
    } catch (e) {
      throw AudioRecordingException(
        'Failed to cancel recording: $e',
        AudioRecordingError.recordingFailed,
      );
    }
  }
  
  void _startTimers() {
    // Duration tracking
    _durationTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      _currentDuration += const Duration(milliseconds: 100);
    });
    
    // Amplitude tracking for waveform
    _amplitudeTimer = Timer.periodic(const Duration(milliseconds: 50), (_) async {
      try {
        final amplitude = await _recorder?.getAmplitude();
        if (amplitude == null) return;
        
        // Debug: Print raw amplitude values to understand the range
        print('🎵 Raw amplitude: current=${amplitude.current}, max=${amplitude.max}');
        
        // Handle amplitude normalization for real audio visualization
        double waveValue;
        
        // amplitude.current is typically in dB range (-160 to 0)
        if (amplitude.current <= 0) {
          // Standard dB range (-160 to 0) - normalize to 0-1 range
          final dbValue = amplitude.current.clamp(-60.0, 0.0); // Focus on -60 to 0 dB range for voice
          waveValue = (dbValue + 60.0) / 60.0;
          
          // Apply exponential scaling for better voice pattern visualization
          waveValue = waveValue * waveValue; // Square for more dramatic differences
        } else {
          // Positive values - treat as linear amplitude (0 to some max)
          final maxExpected = amplitude.max > 0 ? amplitude.max : 1.0;
          waveValue = (amplitude.current / maxExpected).clamp(0.0, 1.0);
        }
        
        // Allow true silence - no artificial minimum
        waveValue = waveValue.clamp(0.0, 1.0);
        
        _waveformData.add(waveValue);
        
        // Keep only last 100 samples to avoid memory issues
        if (_waveformData.length > 100) {
          _waveformData.removeAt(0);
        }
        
        print('🎵 Normalized wave value: $waveValue (from ${amplitude.current})');
        
        _stateController?.add(RecordingState.recording(
          duration: _currentDuration,
          waveformData: List.from(_waveformData),
          amplitude: waveValue,
        ));
      } catch (e) {
        print('⚠️ AudioRecordingService: Amplitude error - $e');
      }
    });
  }
  
  void _stopTimers() {
    _durationTimer?.cancel();
    _amplitudeTimer?.cancel();
    _durationTimer = null;
    _amplitudeTimer = null;
  }
  
  Future<void> _cleanupRecorder() async {
    if (_recorder != null) {
      try {
        if (await _recorder!.isRecording()) {
          await _recorder!.stop();
        }
        _recorder!.dispose();
      } catch (e) {
        print('⚠️ AudioRecordingService: Error during recorder cleanup - $e');
      }
      _recorder = null;
    }
  }
  
  void dispose() {
    _stopTimers();
    _stateController?.close();
    _stateController = null;
    _recorder?.dispose();
    _recorder = null;
  }
}

@freezed
class RecordingState with _$RecordingState {
  const factory RecordingState.idle() = _RecordingIdle;
  
  const factory RecordingState.recording({
    required Duration duration,
    required List<double> waveformData,
    required double amplitude,
  }) = _RecordingActive;
  
  const factory RecordingState.paused({
    required Duration duration,
    required List<double> waveformData,
  }) = _RecordingPaused;
  
  const factory RecordingState.stopped({
    required Duration duration,
    required List<double> waveformData,
  }) = _RecordingStopped;
  
  const factory RecordingState.cancelled() = _RecordingCancelled;
}

enum AudioRecordingError {
  permissionDenied,
  deviceNotSupported,
  recordingInProgress,
  noActiveRecording,
  fileSystemError,
  platformError,
  recordingFailed,
}

class AudioRecordingException implements Exception {
  final String message;
  final AudioRecordingError? errorType;
  
  const AudioRecordingException(this.message, [this.errorType]);
  
  @override
  String toString() => 'AudioRecordingException: $message';
}