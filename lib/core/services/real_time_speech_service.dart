import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';
import '../../features/messaging/data/models/real_time_speech_models.dart';

class RealTimeSpeechService {
  final SpeechToText _speechToText = SpeechToText();
  final StreamController<RealTimeSpeechState> _stateController = 
      StreamController<RealTimeSpeechState>.broadcast();
  
  Timer? _durationTimer;
  Timer? _waveformTimer;
  Duration _currentDuration = Duration.zero;
  final List<double> _waveformData = [];
  String _currentText = '';
  double _currentConfidence = 0.0;
  bool _initialized = false;
  bool _isListening = false;
  
  Stream<RealTimeSpeechState> get stateStream => _stateController.stream;
  
  Future<bool> initialize() async {
    if (!_initialized) {
      try {
        _initialized = await _speechToText.initialize(
          onError: _onSpeechError,
          onStatus: _onSpeechStatus,
          debugLogging: true,
        );
        
        if (_initialized) {
          _stateController.add(const RealTimeSpeechState.idle());
        }
      } catch (e) {
        print('Failed to initialize speech recognition: $e');
        _initialized = false;
      }
    }
    return _initialized;
  }
  
  Future<void> startListening({String? languageCode}) async {
    if (!_initialized) {
      throw RealTimeSpeechException(
        'Service not initialized',
        RealTimeSpeechError.notAvailable,
      );
    }
    
    if (_isListening) {
      return; // Already listening
    }
    
    try {
      _currentText = '';
      _currentConfidence = 0.0;
      _currentDuration = Duration.zero;
      _waveformData.clear();
      
      await _speechToText.listen(
        onResult: _onSpeechResult,
        localeId: languageCode ?? 'en-US',
        listenFor: const Duration(minutes: 5), // Extended listening time
        pauseFor: const Duration(seconds: 3),
        partialResults: true, // Enable real-time partial results
        cancelOnError: false,
        listenMode: ListenMode.confirmation,
      );
      
      _isListening = true;
      _startTimers();
      
    } catch (e) {
      _handleError('Failed to start listening', e);
    }
  }
  
  Future<void> stopListening() async {
    if (!_isListening) {
      return;
    }
    
    try {
      await _speechToText.stop();
      _isListening = false;
      _stopTimers();
      
      // Emit final result
      _stateController.add(RealTimeSpeechState.completed(
        finalText: _currentText,
        confidence: _currentConfidence,
        duration: _currentDuration,
      ));
      
    } catch (e) {
      _handleError('Failed to stop listening', e);
    }
  }
  
  Future<void> cancelListening() async {
    if (!_isListening) {
      return;
    }
    
    try {
      await _speechToText.cancel();
      _isListening = false;
      _stopTimers();
      
      _stateController.add(const RealTimeSpeechState.idle());
    } catch (e) {
      _handleError('Failed to cancel listening', e);
    }
  }
  
  void _onSpeechResult(result) {
    _currentText = result.recognizedWords;
    _currentConfidence = result.confidence;
    
    if (_isListening) {
      _stateController.add(RealTimeSpeechState.listening(
        currentText: _currentText,
        isListening: true,
        confidence: _currentConfidence,
        duration: _currentDuration,
        waveformData: List.from(_waveformData),
      ));
    }
  }
  
  void _onSpeechError(error) {
    print('Speech recognition error: $error');
    _isListening = false;
    _stopTimers();
    
    RealTimeSpeechError errorType = RealTimeSpeechError.recognitionFailed;
    String message = 'Speech recognition error';
    
    if (error.errorMsg != null) {
      message = error.errorMsg!;
      
      if (error.errorMsg!.contains('permission')) {
        errorType = RealTimeSpeechError.permissionDenied;
      } else if (error.errorMsg!.contains('network')) {
        errorType = RealTimeSpeechError.networkRequired;
      } else if (error.errorMsg!.contains('language')) {
        errorType = RealTimeSpeechError.languageUnavailable;
      }
    }
    
    _stateController.add(RealTimeSpeechState.error(
      message: message,
      errorType: errorType,
    ));
  }
  
  void _onSpeechStatus(String status) {
    print('Speech recognition status: $status');
    
    if (status == 'notListening' && _isListening) {
      // Speech recognition stopped unexpectedly
      _isListening = false;
      _stopTimers();
      
      if (_currentText.isNotEmpty) {
        _stateController.add(RealTimeSpeechState.completed(
          finalText: _currentText,
          confidence: _currentConfidence,
          duration: _currentDuration,
        ));
      } else {
        _stateController.add(const RealTimeSpeechState.idle());
      }
    }
  }
  
  void _startTimers() {
    // Duration tracking
    _durationTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      _currentDuration += const Duration(milliseconds: 100);
    });
    
    // Simulated waveform data (since we can't get real amplitude during speech recognition)
    _waveformTimer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      // Generate simulated waveform based on speech activity
      double waveValue = 0.0;
      
      if (_isListening && _currentText.isNotEmpty) {
        // Generate more active waveform when text is being recognized
        waveValue = 0.3 + (Random().nextDouble() * 0.7);
      } else if (_isListening) {
        // Low activity when listening but no text yet
        waveValue = Random().nextDouble() * 0.2;
      }
      
      _waveformData.add(waveValue);
      
      // Keep only last 100 samples
      if (_waveformData.length > 100) {
        _waveformData.removeAt(0);
      }
    });
  }
  
  void _stopTimers() {
    _durationTimer?.cancel();
    _waveformTimer?.cancel();
    _durationTimer = null;
    _waveformTimer = null;
  }
  
  void _handleError(String message, dynamic error) {
    _isListening = false;
    _stopTimers();
    
    _stateController.add(RealTimeSpeechState.error(
      message: message,
      errorType: RealTimeSpeechError.recognitionFailed,
    ));
  }
  
  void dispose() {
    _stopTimers();
    _speechToText.stop();
    _stateController.close();
  }
}