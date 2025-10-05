import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../providers/voice_input_provider.dart';
import '../../data/models/voice_input_models.dart';
import 'voice_waveform_widget.dart';
import 'language_selector_widget.dart';

class VoiceRecorderWidget extends ConsumerStatefulWidget {
  const VoiceRecorderWidget({
    super.key,
    required this.channelId,
    required this.onTranscriptionComplete,
    this.onError,
    this.enabled = true,
    this.showLanguageSelector = false,
  });

  final String channelId;
  final Function(String transcription) onTranscriptionComplete;
  final Function(String error)? onError;
  final bool enabled;
  final bool showLanguageSelector;

  @override
  ConsumerState<VoiceRecorderWidget> createState() => _VoiceRecorderWidgetState();
}

class _VoiceRecorderWidgetState extends ConsumerState<VoiceRecorderWidget>
    with TickerProviderStateMixin {
  late AnimationController _pulseAnimationController;
  late Animation<double> _pulseAnimation;
  bool _showLanguageSelector = false;
  AudioPlayer? _audioPlayer;
  bool _isPlaying = false;
  Duration _playbackPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _pulseAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _pulseAnimationController.dispose();
    _audioPlayer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final voiceInputState = ref.watch(voiceInputProvider(widget.channelId));
    final selectedLanguage = ref.watch(selectedLanguageProvider);
    
    // Listen to voice input state changes
    ref.listen(voiceInputProvider(widget.channelId), (previous, next) {
      next.when(
        idle: () {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
        },
        recordingRequested: () {
          // Show loading state
        },
        recording: (duration, waveformData, amplitude, audioPath) {
          _pulseAnimationController.repeat(reverse: true);
        },
        recordingPaused: (duration, waveformData, audioPath) {
          _pulseAnimationController.stop();
        },
        recordingComplete: (audioPath, duration, waveformData) {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
        },
        transcribing: (audioPath, duration, waveformData) {
          // Keep animation stopped during transcription
        },
        transcriptionComplete: (audioPath, transcription, confidence, duration, waveformData) {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
          widget.onTranscriptionComplete(transcription);
        },
        error: (message, errorType, audioPath, duration, waveformData) {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
          widget.onError?.call(message);
        },
      );
    });

    return voiceInputState.when(
      idle: () => _buildIdleState(context, selectedLanguage),
      recordingRequested: () => _buildLoadingState(context),
      recording: (duration, waveformData, amplitude, audioPath) =>
          _buildRecordingState(context, duration, waveformData, amplitude),
      recordingPaused: (duration, waveformData, audioPath) =>
          _buildPausedState(context, duration, waveformData),
      recordingComplete: (audioPath, duration, waveformData) =>
          _buildCompletedState(context, audioPath, duration, waveformData),
      transcribing: (audioPath, duration, waveformData) =>
          _buildTranscribingState(context, duration),
      transcriptionComplete: (audioPath, transcription, confidence, duration, waveformData) =>
          _buildTranscriptionCompleteState(context, transcription, confidence),
      error: (message, errorType, audioPath, duration, waveformData) =>
          _buildErrorState(context, message, errorType, audioPath, duration, waveformData),
    );
  }

  Widget _buildIdleState(BuildContext context, String selectedLanguage) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_showLanguageSelector)
          LanguageSelectorWidget(
            selectedLanguage: selectedLanguage,
            onLanguageSelected: _selectLanguage,
            onDismiss: () => setState(() => _showLanguageSelector = false),
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onLongPress: widget.showLanguageSelector ? _toggleLanguageSelector : null,
              child: IconButton(
                onPressed: widget.enabled ? _startRecording : null,
                icon: const Icon(Icons.mic),
                tooltip: widget.showLanguageSelector 
                    ? 'Tap to record, long press for language'
                    : 'Record voice message',
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Starting recording...',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildRecordingState(
    BuildContext context,
    Duration duration,
    List<double> waveformData,
    double amplitude,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: colorScheme.primary.withOpacity(0.3 * _pulseAnimation.value),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: _cancelRecording,
                    icon: const Icon(Icons.close),
                    tooltip: 'Cancel recording',
                    style: IconButton.styleFrom(
                      foregroundColor: colorScheme.error,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Recording ${_formatDuration(duration)}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        VoiceWaveformWidget(
                          waveformData: waveformData,
                          isActive: true,
                          height: 40,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _stopRecording,
                    icon: const Icon(Icons.stop),
                    tooltip: 'Stop recording',
                    style: IconButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPausedState(
    BuildContext context,
    Duration duration,
    List<double> waveformData,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _cancelRecording,
                icon: const Icon(Icons.close),
                tooltip: 'Cancel recording',
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Paused ${_formatDuration(duration)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    VoiceWaveformWidget(
                      waveformData: waveformData,
                      isActive: false,
                      height: 40,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _stopRecording,
                icon: const Icon(Icons.stop),
                tooltip: 'Stop recording',
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedState(
    BuildContext context,
    String audioPath,
    Duration duration,
    List<double> waveformData,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _resetToIdle,
                icon: const Icon(Icons.close),
                tooltip: 'Cancel',
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Recording complete (${_formatDuration(duration)})',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    VoiceWaveformWidget(
                      waveformData: waveformData,
                      isActive: false,
                      height: 40,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: _resetToIdle,
                child: const Text('Record Again'),
              ),
              IconButton(
                onPressed: () => _togglePlayback(audioPath),
                icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                tooltip: _isPlaying ? 'Pause playback' : 'Play recording',
                style: IconButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondaryContainer,
                  foregroundColor: theme.colorScheme.onSecondaryContainer,
                ),
              ),
              FilledButton(
                onPressed: _transcribeAudio,
                child: const Text('Transcribe'),
              ),
            ],
          ),
          if (_totalDuration.inMilliseconds > 0) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  _formatDuration(_playbackPosition),
                  style: theme.textTheme.bodySmall,
                ),
                Expanded(
                  child: Slider(
                    value: _totalDuration.inMilliseconds > 0
                        ? (_playbackPosition.inMilliseconds / _totalDuration.inMilliseconds).clamp(0.0, 1.0)
                        : 0.0,
                    onChanged: (value) => _seekTo(value),
                    activeColor: theme.colorScheme.primary,
                  ),
                ),
                Text(
                  _formatDuration(_totalDuration),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTranscribingState(BuildContext context, Duration duration) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Transcribing audio...',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildTranscriptionCompleteState(
    BuildContext context,
    String transcription,
    double confidence,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Transcription complete',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (confidence < 0.8) ...[
            const SizedBox(height: 4),
            Text(
              'Confidence: ${(confidence * 100).toStringAsFixed(0)}%',
              style: theme.textTheme.bodySmall?.copyWith(
                color: confidence > 0.6
                    ? colorScheme.primary
                    : colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    String message,
    VoiceInputError errorType,
    String? audioPath,
    Duration? duration,
    List<double>? waveformData,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final canRetry = errorType == VoiceInputError.transcriptionFailed && audioPath != null;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.error_outline,
                  color: colorScheme.onErrorContainer,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: _resetToIdle,
                child: const Text('Dismiss'),
              ),
              if (canRetry)
                FilledButton(
                  onPressed: _retryTranscription,
                  child: const Text('Retry'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Action methods
  void _startRecording() {
    ref.read(voiceInputProvider(widget.channelId).notifier).startRecording();
  }

  void _stopRecording() {
    ref.read(voiceInputProvider(widget.channelId).notifier).stopRecording();
  }

  void _cancelRecording() {
    ref.read(voiceInputProvider(widget.channelId).notifier).cancelRecording();
  }

  void _transcribeAudio() {
    final selectedLanguage = ref.read(selectedLanguageProvider);
    ref.read(voiceInputProvider(widget.channelId).notifier)
        .transcribeAudio(languageCode: selectedLanguage);
  }

  void _retryTranscription() {
    final selectedLanguage = ref.read(selectedLanguageProvider);
    ref.read(voiceInputProvider(widget.channelId).notifier)
        .retryTranscription(languageCode: selectedLanguage);
  }

  void _resetToIdle() {
    _stopPlayback();
    _audioPlayer?.dispose();
    _audioPlayer = null;
    setState(() {
      _totalDuration = Duration.zero;
      _playbackPosition = Duration.zero;
    });
    ref.read(voiceInputProvider(widget.channelId).notifier).resetToIdle();
  }

  void _toggleLanguageSelector() {
    setState(() {
      _showLanguageSelector = !_showLanguageSelector;
    });
  }

  void _selectLanguage(String languageCode) {
    ref.read(selectedLanguageProvider.notifier).setLanguage(languageCode);
    setState(() {
      _showLanguageSelector = false;
    });
  }

  Future<void> _togglePlayback(String audioPath) async {
    if (_audioPlayer == null) {
      _audioPlayer = AudioPlayer();
      
      // Listen to position changes
      _audioPlayer!.positionStream.listen((position) {
        if (mounted) {
          setState(() {
            _playbackPosition = position;
          });
        }
      });
      
      // Listen to player state changes
      _audioPlayer!.playerStateStream.listen((state) {
        if (mounted) {
          setState(() {
            _isPlaying = state.playing;
            // Reset position when playback completes
            if (state.processingState == ProcessingState.completed) {
              _playbackPosition = Duration.zero;
            }
          });
        }
      });
      
      // Listen to duration changes
      _audioPlayer!.durationStream.listen((duration) {
        if (mounted && duration != null) {
          setState(() {
            _totalDuration = duration;
          });
        }
      });
      
      try {
        await _audioPlayer!.setFilePath(audioPath);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error loading audio: $e')),
          );
        }
        return;
      }
    }
    
    if (_isPlaying) {
      await _audioPlayer!.pause();
    } else {
      await _audioPlayer!.play();
    }
  }
  
  void _seekTo(double value) {
    if (_audioPlayer != null && _totalDuration.inMilliseconds > 0) {
      final position = Duration(
        milliseconds: (_totalDuration.inMilliseconds * value).round(),
      );
      _audioPlayer!.seek(position);
    }
  }
  
  void _stopPlayback() {
    _audioPlayer?.stop();
    setState(() {
      _isPlaying = false;
      _playbackPosition = Duration.zero;
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}