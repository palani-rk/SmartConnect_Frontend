import 'package:flutter/material.dart';
import '../../data/models/template/section.dart';

/// Section list card for Welcome Page
/// Displays section overview with completion status and progress
class SectionListCard extends StatelessWidget {
  final Section section;
  final int answeredCount;
  final int totalQuestions;
  final bool isCompleted;
  final VoidCallback onTap;

  const SectionListCard({
    super.key,
    required this.section,
    required this.answeredCount,
    required this.totalQuestions,
    required this.isCompleted,
    required this.onTap,
  });

  /// Compute progress percentage
  double get progress =>
      totalQuestions == 0 ? 0 : (answeredCount / totalQuestions);

  /// Get status icon based on completion
  IconData get statusIcon {
    if (isCompleted) return Icons.check_circle;
    if (answeredCount > 0) return Icons.edit;
    return Icons.circle_outlined;
  }

  /// Get status color based on completion
  Color _getStatusColor(ColorScheme colorScheme) {
    if (isCompleted) return colorScheme.primary;
    if (answeredCount > 0) return colorScheme.secondary;
    return colorScheme.outlineVariant;
  }

  /// Get status text
  String get statusText {
    if (isCompleted) return 'Completed';
    if (answeredCount > 0) return '$answeredCount of $totalQuestions answered';
    return 'Not started';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final statusColor = _getStatusColor(colorScheme);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with icon and title
              Row(
                children: [
                  Icon(
                    statusIcon,
                    color: statusColor,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      section.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              // Description (if available)
              if (section.description != null &&
                  section.description!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  section.description!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              const SizedBox(height: 12),

              // Question count and status
              Row(
                children: [
                  Icon(
                    Icons.question_answer_outlined,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$totalQuestions question${totalQuestions != 1 ? 's' : ''}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '•',
                    style: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    statusText,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                ),
              ),

              const SizedBox(height: 4),

              // Progress percentage
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${(progress * 100).toInt()}%',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
