import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:whisper_flutter_plus/whisper_flutter_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../features/messaging/data/models/voice_input_models.dart';

class SpeechTranscriptionService {
  WhisperFlutterPlus? _whisper;
  final Connectivity _connectivity = Connectivity();
  bool _initialized = false;
  
  Future<bool> initialize() async {
    if (!_initialized) {
      try {
        // Only initialize on mobile platforms
        if (!kIsWeb) {
          _whisper = WhisperFlutterPlus();
          _initialized = true;
        } else {
          // Web platform not supported for file transcription
          _initialized = false;
        }
      } catch (e) {
        print('Failed to initialize Whisper: $e');
        _initialized = false;
      }
    }
    return _initialized;
  }
  
  Future<TranscriptionResult> transcribeFromFile(
    String filePath, {
    String? languageCode,
  }) async {
    if (kIsWeb) {
      throw TranscriptionException('File transcription not supported on web platform');
    }
    
    if (_whisper == null) {
      throw TranscriptionException('Whisper not initialized');
    }
    
    try {
      final result = await _whisper!.transcribe(
        audioPath: filePath,
        language: languageCode ?? 'en',
        isTranslate: false,
      );
      
      return TranscriptionResult(
        text: result,
        confidence: 1.0, // Whisper doesn't provide confidence scores
        language: languageCode ?? 'en-US',
        method: TranscriptionMethod.device,
      );
      
    } catch (e) {
      throw TranscriptionException('Whisper transcription failed: $e');
    }
  }
  
  
  Future<List<LanguageConfig>> getAvailableLanguages() async {
    // Return static language list for Whisper
    return LanguageSupport.getAvailableLanguages();
  }
  
  void dispose() {
    // Cleanup if needed
  }
}

class LanguageSupport {
  static const Map<String, LanguageConfig> supportedLanguages = {
    'en-US': LanguageConfig(
      code: 'en-US',
      displayName: 'English (US)',
      flag: '🇺🇸',
      deviceSupported: true,
      whisperSupported: true,
    ),
    'hi-IN': LanguageConfig(
      code: 'hi-IN',
      displayName: 'Hindi',
      flag: '🇮🇳',
      deviceSupported: true,
      whisperSupported: true,
    ),
    'ta-IN': LanguageConfig(
      code: 'ta-IN',
      displayName: 'Tamil',
      flag: '🇮🇳',
      deviceSupported: false,
      whisperSupported: true,
    ),
    'kn-IN': LanguageConfig(
      code: 'kn-IN',
      displayName: 'Kannada',
      flag: '🇮🇳',
      deviceSupported: false,
      whisperSupported: true,
    ),
  };
  
  static List<LanguageConfig> getAvailableLanguages() {
    return supportedLanguages.values.toList();
  }
  
  static LanguageConfig getOptimalLanguageForDevice(String preferredLanguage) {
    final config = supportedLanguages[preferredLanguage];
    if (config?.deviceSupported == true) {
      return config!;
    }
    
    // Fallback to English if preferred language not supported on device
    return supportedLanguages['en-US']!;
  }
  
  static LanguageConfig? getLanguageConfig(String localeId) {
    return supportedLanguages[localeId];
  }
}

class TranscriptionException implements Exception {
  final String message;
  
  const TranscriptionException(this.message);
  
  @override
  String toString() => 'TranscriptionException: $message';
}