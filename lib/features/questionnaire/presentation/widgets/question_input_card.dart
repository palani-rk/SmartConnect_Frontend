import 'package:flutter/material.dart';
import '../../data/models/template/question.dart';
import 'question_input/question_input.dart';

/// Question input card for Questionnaire Page
/// Displays current question with centered layout and submit button
class QuestionInputCard extends StatefulWidget {
  final Question question;
  final dynamic currentValue;
  final ValueChanged<dynamic>? onChanged;
  final VoidCallback? onSubmit;
  final bool isEditing;
  final String submitButtonText;
  final int? currentQuestionNumber;
  final int? totalQuestions;

  const QuestionInputCard({
    super.key,
    required this.question,
    this.currentValue,
    this.onChanged,
    this.onSubmit,
    this.isEditing = false,
    this.submitButtonText = 'Next',
    this.currentQuestionNumber,
    this.totalQuestions,
  });

  @override
  State<QuestionInputCard> createState() => _QuestionInputCardState();
}

class _QuestionInputCardState extends State<QuestionInputCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  dynamic _currentValue;
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.currentValue;
    _validateValue(_currentValue);

    // Fade-in animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
  }

  @override
  void didUpdateWidget(QuestionInputCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.question.id != widget.question.id) {
      // Question changed, restart animation
      _animationController.reset();
      _animationController.forward();
      _currentValue = widget.currentValue;
      _validateValue(_currentValue);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleValueChanged(dynamic value) {
    setState(() {
      _currentValue = value;
      _validateValue(value);
    });
    widget.onChanged?.call(value);
  }

  void _validateValue(dynamic value) {
    // Basic validation - check if required field has value
    if (widget.question.required) {
      if (value == null) {
        _isValid = false;
        return;
      }
      if (value is String && value.trim().isEmpty) {
        _isValid = false;
        return;
      }
      if (value is List && value.isEmpty) {
        _isValid = false;
        return;
      }
    }
    _isValid = true;
  }

  void _handleSubmit() {
    if (_isValid && widget.onSubmit != null) {
      widget.onSubmit!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Card(
              elevation: 2,
              color: colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Question number indicator
                    if (widget.currentQuestionNumber != null &&
                        widget.totalQuestions != null) ...[
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${widget.currentQuestionNumber} / ${widget.totalQuestions}',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Question text
                    RichText(
                      text: TextSpan(
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                        children: [
                          TextSpan(text: widget.question.questionText),
                          if (widget.question.required)
                            TextSpan(
                              text: ' *',
                              style: TextStyle(color: colorScheme.error),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Question input widget
                    QuestionInput(
                      question: widget.question,
                      currentValue: _currentValue,
                      onChanged: _handleValueChanged,
                      onSubmit: _handleSubmit,
                    ),

                    const SizedBox(height: 24),

                    // Submit button
                    FilledButton(
                      onPressed: _isValid ? _handleSubmit : null,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.submitButtonText,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: _isValid
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurface.withValues(alpha: 0.38),
                            ),
                          ),
                          if (widget.submitButtonText.toLowerCase() == 'next' ||
                              widget.submitButtonText
                                  .toLowerCase()
                                  .contains('continue')) ...[
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward,
                              color: _isValid
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurface.withValues(alpha: 0.38),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Required field indicator
                    if (widget.question.required) ...[
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          '* Required field',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
