import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/real_time_speech_models.dart';
import '../../../../core/services/real_time_speech_service.dart';

part 'real_time_speech_provider.g.dart';

// Real-time speech service provider
@Riverpod(keepAlive: true)
RealTimeSpeechService realTimeSpeechService(RealTimeSpeechServiceRef ref) {
  final service = RealTimeSpeechService();
  ref.onDispose(() => service.dispose());
  return service;
}

// Real-time speech provider
@riverpod
class RealTimeSpeech extends _$RealTimeSpeech {
  StreamSubscription? _speechSubscription;
  
  @override
  RealTimeSpeechState build(String channelId) {
    ref.onDispose(() {
      _speechSubscription?.cancel();
    });
    
    return const RealTimeSpeechState.idle();
  }
  
  Future<void> startListening({String? languageCode}) async {
    try {
      print('🎤 RealTimeSpeechProvider: startListening called');
      
      final speechService = ref.read(realTimeSpeechServiceProvider);
      
      print('🎤 RealTimeSpeechProvider: Initializing speech service...');
      final initialized = await speechService.initialize();
      
      if (!initialized) {
        throw RealTimeSpeechException(
          'Speech recognition not available',
          RealTimeSpeechError.notAvailable,
        );
      }
      
      print('🎤 RealTimeSpeechProvider: Starting listening...');
      
      // Listen to speech service state changes
      _speechSubscription?.cancel();
      _speechSubscription = speechService.stateStream.listen((speechState) {
        state = speechState;
      });
      
      await speechService.startListening(languageCode: languageCode);
      
      print('✅ RealTimeSpeechProvider: Listening started');
    } catch (e) {
      print('❌ RealTimeSpeechProvider: Start listening failed - $e');
      
      RealTimeSpeechError errorType = RealTimeSpeechError.recognitionFailed;
      if (e is RealTimeSpeechException && e.errorType != null) {
        errorType = e.errorType!;
      }
      
      state = RealTimeSpeechState.error(
        message: 'Failed to start listening: $e',
        errorType: errorType,
      );
    }
  }
  
  Future<void> stopListening() async {
    try {
      final speechService = ref.read(realTimeSpeechServiceProvider);
      await speechService.stopListening();
    } catch (e) {
      print('❌ RealTimeSpeechProvider: Stop listening failed - $e');
      state = RealTimeSpeechState.error(
        message: 'Failed to stop listening: $e',
        errorType: RealTimeSpeechError.recognitionFailed,
      );
    }
  }
  
  Future<void> cancelListening() async {
    try {
      final speechService = ref.read(realTimeSpeechServiceProvider);
      await speechService.cancelListening();
    } catch (e) {
      print('❌ RealTimeSpeechProvider: Cancel listening failed - $e');
      state = const RealTimeSpeechState.idle();
    }
  }
  
  void resetToIdle() {
    _speechSubscription?.cancel();
    _speechSubscription = null;
    state = const RealTimeSpeechState.idle();
  }
}

// Selected language provider (reused from voice input)
@riverpod
class RealTimeSpeechLanguage extends _$RealTimeSpeechLanguage {
  @override
  String build() {
    return 'en-US'; // Default language
  }
  
  void setLanguage(String languageCode) {
    state = languageCode;
  }
}