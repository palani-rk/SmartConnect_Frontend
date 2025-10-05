import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/real_time_speech_provider.dart';
import '../../data/models/real_time_speech_models.dart';
import 'voice_waveform_widget.dart';
import 'language_selector_widget.dart';

class RealTimeSpeechWidget extends ConsumerStatefulWidget {
  const RealTimeSpeechWidget({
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
  ConsumerState<RealTimeSpeechWidget> createState() => _RealTimeSpeechWidgetState();
}

class _RealTimeSpeechWidgetState extends ConsumerState<RealTimeSpeechWidget>
    with TickerProviderStateMixin {
  late AnimationController _pulseAnimationController;
  late Animation<double> _pulseAnimation;
  bool _showLanguageSelector = false;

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Disable for web platform
    if (kIsWeb) {
      return const SizedBox.shrink();
    }

    final speechState = ref.watch(realTimeSpeechProvider(widget.channelId));
    final selectedLanguage = ref.watch(realTimeSpeechLanguageProvider);
    
    // Listen to speech state changes
    ref.listen(realTimeSpeechProvider(widget.channelId), (previous, next) {
      next.when(
        idle: () {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
        },
        listening: (currentText, isListening, confidence, duration, waveformData) {
          if (isListening) {
            _pulseAnimationController.repeat(reverse: true);
          } else {
            _pulseAnimationController.stop();
          }
        },
        completed: (finalText, confidence, duration) {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
          widget.onTranscriptionComplete(finalText);
        },
        error: (message, errorType) {
          _pulseAnimationController.stop();
          _pulseAnimationController.reset();
          widget.onError?.call(message);
        },
      );
    });

    return speechState.when(
      idle: () => _buildIdleState(context, selectedLanguage),
      listening: (currentText, isListening, confidence, duration, waveformData) =>
          _buildListeningState(context, currentText, confidence, duration, waveformData),
      completed: (finalText, confidence, duration) =>
          _buildCompletedState(context, finalText, confidence, duration),
      error: (message, errorType) =>
          _buildErrorState(context, message, errorType),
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
                onPressed: widget.enabled ? _startListening : null,
                icon: const Icon(Icons.mic),
                tooltip: widget.showLanguageSelector 
                    ? 'Tap to start, long press for language'
                    : 'Start speech recognition',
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

  Widget _buildListeningState(
    BuildContext context,
    String currentText,
    double confidence,
    Duration duration,
    List<double> waveformData,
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
                    onPressed: _cancelListening,
                    icon: const Icon(Icons.close),
                    tooltip: 'Cancel',
                    style: IconButton.styleFrom(
                      foregroundColor: colorScheme.error,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Listening ${_formatDuration(duration)}',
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
                        if (currentText.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentText,
                                  style: theme.textTheme.bodyMedium,
                                ),
                                if (confidence > 0) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    'Confidence: ${(confidence * 100).toStringAsFixed(0)}%',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: confidence > 0.7 
                                          ? colorScheme.primary 
                                          : colorScheme.outline,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _stopListening,
                    icon: const Icon(Icons.stop),
                    tooltip: 'Stop and use text',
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

  Widget _buildCompletedState(
    BuildContext context,
    String finalText,
    double confidence,
    Duration duration,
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
                'Recognition complete (${_formatDuration(duration)})',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (confidence > 0 && confidence < 0.9) ...[
            const SizedBox(height: 4),
            Text(
              'Confidence: ${(confidence * 100).toStringAsFixed(0)}%',
              style: theme.textTheme.bodySmall?.copyWith(
                color: confidence > 0.7
                    ? colorScheme.primary
                    : colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              finalText,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: _resetToIdle,
                child: const Text('Try Again'),
              ),
              FilledButton(
                onPressed: () => widget.onTranscriptionComplete(finalText),
                child: const Text('Use Text'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    String message,
    RealTimeSpeechError errorType,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
              if (errorType != RealTimeSpeechError.permissionDenied)
                FilledButton(
                  onPressed: () => _startListening(),
                  child: const Text('Retry'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Action methods
  void _startListening() {
    final selectedLanguage = ref.read(realTimeSpeechLanguageProvider);
    ref.read(realTimeSpeechProvider(widget.channelId).notifier)
        .startListening(languageCode: selectedLanguage);
  }

  void _stopListening() {
    ref.read(realTimeSpeechProvider(widget.channelId).notifier).stopListening();
  }

  void _cancelListening() {
    ref.read(realTimeSpeechProvider(widget.channelId).notifier).cancelListening();
  }

  void _resetToIdle() {
    ref.read(realTimeSpeechProvider(widget.channelId).notifier).resetToIdle();
  }

  void _toggleLanguageSelector() {
    setState(() {
      _showLanguageSelector = !_showLanguageSelector;
    });
  }

  void _selectLanguage(String languageCode) {
    ref.read(realTimeSpeechLanguageProvider.notifier).setLanguage(languageCode);
    setState(() {
      _showLanguageSelector = false;
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}