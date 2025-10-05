import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/messaging_provider.dart';
import 'voice_recorder_widget.dart';

class MessageInput extends ConsumerStatefulWidget {
  const MessageInput({
    super.key,
    required this.channelId,
    this.onMessageSent,
    this.enableVoiceInput = true,
    this.showLanguageSelector = false,
  });

  final String channelId;
  final VoidCallback? onMessageSent;
  final bool enableVoiceInput;
  final bool showLanguageSelector;

  @override
  ConsumerState<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends ConsumerState<MessageInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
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
            color: colorScheme.outline.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Voice recorder widget (appears above input when active)
            if (widget.enableVoiceInput && !kIsWeb)
              VoiceRecorderWidget(
                channelId: widget.channelId,
                onTranscriptionComplete: _handleTranscription,
                onError: _handleVoiceError,
                showLanguageSelector: widget.showLanguageSelector,
              ),
            
            // Main input row
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Text input field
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
                            color: colorScheme.outline.withOpacity(0.5),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            color: colorScheme.outline.withOpacity(0.5),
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
                
                // Send button
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  child: FloatingActionButton.small(
                    onPressed: _canSendMessage(messageInputText, messageSenderState)
                        ? () => _sendMessage()
                        : null,
                    backgroundColor: _canSendMessage(messageInputText, messageSenderState)
                        ? colorScheme.primary
                        : colorScheme.outline.withOpacity(0.3),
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

  void _handleTranscription(String transcription) {
    // Update the text field with transcribed content
    _controller.text = transcription;
    ref.read(messageInputProvider.notifier).updateText(transcription);
    
    // Focus the text field for potential editing
    _focusNode.requestFocus();
  }

  void _handleVoiceError(String error) {
    // Show error snackbar
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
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
}