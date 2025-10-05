import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/messaging_provider.dart';
import '../providers/voice_input_provider.dart';

class MessageInput extends ConsumerStatefulWidget {
  const MessageInput({
    super.key,
    required this.channelId,
    this.onMessageSent,
    this.enableVoiceInput = true,
  });

  final String channelId;
  final VoidCallback? onMessageSent;
  final bool enableVoiceInput;

  @override
  ConsumerState<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends ConsumerState<MessageInput>
    with TickerProviderStateMixin {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  
  // Voice input animation controllers
  late AnimationController _voiceAnimationController;
  
  // Voice input UI state
  bool _showLanguageSelector = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    
    // Initialize voice input animations
    _voiceAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _voiceAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final messageSenderState = ref.watch(messageSenderProvider);
    final messageInputText = ref.watch(messageInputProvider);

    ref.listen(messageSenderProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          _controller.clear();
          ref.read(messageInputProvider.notifier).clear();
          widget.onMessageSent?.call();
        },
      );
    });

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Voice input button
            if (widget.enableVoiceInput)
              IconButton(
                onPressed: _startVoiceRecording,
                icon: const Icon(Icons.mic),
                tooltip: 'Voice message',
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                ),
              ),
            if (widget.enableVoiceInput) const SizedBox(width: 8),
            Expanded(
              child: Container(
                constraints: const BoxConstraints(maxHeight: 120),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.newline,
                  enabled: !messageSenderState.isLoading,
                  onChanged: (value) {
                    ref.read(messageInputProvider.notifier).updateText(value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.outline.withValues(alpha: 0.5),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.outline.withValues(alpha: 0.5),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.primary,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest,
                  ),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ),
            const SizedBox(width: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: FloatingActionButton.small(
                onPressed: _canSendMessage(messageInputText, messageSenderState)
                    ? () => _sendMessage()
                    : null,
                backgroundColor: _canSendMessage(messageInputText, messageSenderState)
                    ? colorScheme.primary
                    : colorScheme.outline.withValues(alpha: 0.3),
                foregroundColor: _canSendMessage(messageInputText, messageSenderState)
                    ? colorScheme.onPrimary
                    : colorScheme.onSurfaceVariant,
                child: messageSenderState.isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colorScheme.onPrimary,
                          ),
                        ),
                      )
                    : const Icon(Icons.send, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _canSendMessage(String messageText, AsyncValue<void> senderState) {
    return messageText.trim().isNotEmpty && !senderState.isLoading;
  }

  void _sendMessage() {
    final content = _controller.text.trim();
    if (content.isEmpty) return;

    ref.read(messageSenderProvider.notifier).sendMessage(
      channelId: widget.channelId,
      content: content,
    );
  }
  
  // Voice input methods
  void _startVoiceRecording() {
    ref.read(voiceInputProvider(widget.channelId).notifier).startRecording();
  }
  
  void _stopVoiceRecording() {
    ref.read(voiceInputProvider(widget.channelId).notifier).stopRecording();
  }
  
  void _cancelVoiceRecording() {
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
  
  void _useTranscribedText() {
    ref.read(voiceInputProvider(widget.channelId).notifier).useTranscribedText();
  }
  
  void _resetVoiceInput() {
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
  
  void _showErrorSnackBar(BuildContext context, String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(
            label: 'Dismiss',
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }
  }
  
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}

// Simple waveform painter for voice recording visualization
class WaveformPainter extends CustomPainter {
  final List<double> waveformData;
  final Color color;
  
  WaveformPainter({
    required this.waveformData,
    required this.color,
  });
  
  @override
  void paint(Canvas canvas, Size size) {
    if (waveformData.isEmpty) return;
    
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    
    final barWidth = size.width / waveformData.length;
    final centerY = size.height / 2;
    
    for (int i = 0; i < waveformData.length; i++) {
      final barHeight = waveformData[i] * size.height * 0.8;
      final x = i * barWidth + barWidth / 2;
      
      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }
  
  @override
  bool shouldRepaint(WaveformPainter oldDelegate) {
    return waveformData != oldDelegate.waveformData ||
           color != oldDelegate.color;
  }
}