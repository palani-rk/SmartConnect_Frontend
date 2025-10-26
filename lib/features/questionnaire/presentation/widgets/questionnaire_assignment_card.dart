import 'package:flutter/material.dart';
import '../../data/models/assignment/assignment.dart';
import '../../data/models/common/enums.dart';

/// Card widget displaying questionnaire assignment information
/// Shows title, status, due date, and completion progress
class QuestionnaireAssignmentCard extends StatelessWidget {
  final TemplateAssignment assignment;
  final VoidCallback onTap;

  const QuestionnaireAssignmentCard({
    super.key,
    required this.assignment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and Status Badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.assignment_outlined,
                    color: colorScheme.primary,
                    size: 24.0,
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      assignment.effectiveTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  _buildStatusBadge(context),
                ],
              ),
              const SizedBox(height: 12.0),

              // Due Date
              if (assignment.dueDate != null)
                Padding(
                  padding: const EdgeInsets.only(left: 36.0, bottom: 12.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 16.0,
                        color: _getStatusColor(context),
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        'Due: ${_formatDueDate(assignment.dueDate!)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _getStatusColor(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(left: 36.0, bottom: 12.0),
                  child: Text(
                    'No due date',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),

              // Progress Text
              Padding(
                padding: const EdgeInsets.only(left: 36.0),
                child: Text(
                  _getProgressText(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 8.0),

              // Progress Bar
              Padding(
                padding: const EdgeInsets.only(left: 36.0),
                child: Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: assignment.completionPercentage,
                        backgroundColor: colorScheme.surfaceContainerHighest,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getProgressColor(context),
                        ),
                        minHeight: 8.0,
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Text(
                      '${(assignment.completionPercentage * 100).toInt()}%',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12.0),

              // Action hint
              Padding(
                padding: const EdgeInsets.only(left: 36.0),
                child: Row(
                  children: [
                    Text(
                      'Tap to complete',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Icon(
                      Icons.arrow_forward,
                      size: 16.0,
                      color: colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build status badge with appropriate color and text
  Widget _buildStatusBadge(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    Color backgroundColor;
    Color textColor;
    String label;
    IconData icon;

    if (assignment.status == AssignmentStatus.completed) {
      backgroundColor = colorScheme.surfaceContainerHighest;
      textColor = colorScheme.onSurfaceVariant;
      label = 'Completed';
      icon = Icons.check_circle_outline;
    } else if (assignment.isOverdue) {
      backgroundColor = colorScheme.errorContainer;
      textColor = colorScheme.onErrorContainer;
      label = 'Overdue';
      icon = Icons.error_outline;
    } else if (assignment.daysUntilDue != null && assignment.daysUntilDue! <= 3) {
      backgroundColor = colorScheme.tertiaryContainer;
      textColor = colorScheme.onTertiaryContainer;
      label = 'Due Soon';
      icon = Icons.schedule;
    } else {
      backgroundColor = colorScheme.primaryContainer;
      textColor = colorScheme.onPrimaryContainer;
      label = 'Active';
      icon = Icons.circle;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.0, color: textColor),
          const SizedBox(width: 4.0),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// Get status-appropriate color
  Color _getStatusColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (assignment.status == AssignmentStatus.completed) {
      return colorScheme.onSurfaceVariant;
    } else if (assignment.isOverdue) {
      return colorScheme.error;
    } else if (assignment.daysUntilDue != null && assignment.daysUntilDue! <= 3) {
      return colorScheme.tertiary;
    } else {
      return colorScheme.primary;
    }
  }

  /// Get progress bar color based on completion rate
  Color _getProgressColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final completionRate = assignment.completionPercentage;

    if (completionRate >= 0.75) {
      return Colors.green;
    } else if (completionRate >= 0.5) {
      return colorScheme.primary;
    } else if (completionRate >= 0.25) {
      return colorScheme.tertiary;
    } else {
      return colorScheme.error;
    }
  }

  /// Get progress text showing submission count
  String _getProgressText() {
    final stats = assignment.submissionStats;
    if (stats == null) {
      return 'No submissions yet';
    }

    final total = stats.totalSubmissions;
    final eligible = stats.totalEligibleUsers;

    return 'Progress: $total/$eligible members completed';
  }

  /// Format due date as "MMM DD, YYYY"
  String _formatDueDate(DateTime date) {
    final month = _getMonthName(date.month);
    final day = date.day.toString().padLeft(2, '0');
    final year = date.year;
    return '$month $day, $year';
  }

  /// Get month name from month number
  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}
