import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/template/section.dart';
import '../../data/models/assignment/assignment.dart';
import '../providers/questionnaire_provider.dart';
import '../providers/questionnaire_response_provider.dart';
import '../providers/questionnaire_navigation_provider.dart';
import '../widgets/section_list_card.dart';
import '../../../../shared/routing/route_names.dart';

/// Page 1: Welcome Screen
/// Purpose: Introduction and section overview
class QuestionnaireWelcomeScreen extends ConsumerWidget {
  final String channelId;
  final String assignmentId;

  const QuestionnaireWelcomeScreen({
    super.key,
    required this.channelId,
    required this.assignmentId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assignmentAsync = ref.watch(
      questionnaireProvider(
        channelId: channelId,
        assignmentId: assignmentId,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: assignmentAsync.when(
          data: (assignment) => Text(assignment.effectiveTitle),
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Questionnaire'),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: assignmentAsync.when(
        data: (assignment) => _buildContent(context, ref, assignment),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _buildError(context, error),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, TemplateAssignment assignment) {
    final responseStateAsync = ref.watch(
      questionnaireResponseProvider(
        channelId: channelId,
        assignmentId: assignmentId,
      ),
    );

    final responseState = responseStateAsync.valueOrNull;

    return Column(
      children: [
        // Header Section
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Welcome Message Card
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome to ${assignment.effectiveTitle}',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          assignment.customInstructions ??
                          'Please complete the following sections. Your responses help us serve you better.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (assignment.dueDate != null) ...[
                          const SizedBox(height: 12),
                          _buildDueDateIndicator(context, assignment.dueDate!),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Section List Title
                Text(
                  'Sections',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Section Cards
                ...assignment.visibleSections.asMap().entries.map((entry) {
                  final sectionIndex = entry.key;
                  final section = entry.value;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: SectionListCard(
                      section: section,
                      answeredCount: _getAnsweredCount(section, responseState),
                      totalQuestions: section.questions?.length ?? 0,
                      isCompleted: _isSectionCompleted(section, responseState),
                      onTap: () => _handleSectionTap(
                        context,
                        ref,
                        sectionIndex,
                        section,
                        responseState,
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ),

        // Bottom Action Button
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 4,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => _handleStartContinue(context, ref, assignment, responseState),
                child: Text(
                  (responseState?.currentSectionResponses.isEmpty ?? true) ? 'Start Questionnaire' : 'Continue',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDueDateIndicator(BuildContext context, DateTime dueDate) {
    final now = DateTime.now();
    final daysUntilDue = dueDate.difference(now).inDays;

    Color bgColor;
    Color textColor;
    String message;

    if (daysUntilDue < 0) {
      bgColor = Colors.red.shade50;
      textColor = Colors.red.shade900;
      message = 'Overdue';
    } else if (daysUntilDue <= 3) {
      bgColor = Colors.orange.shade50;
      textColor = Colors.orange.shade900;
      message = 'Due soon';
    } else {
      bgColor = Colors.green.shade50;
      textColor = Colors.green.shade900;
      message = 'Due in $daysUntilDue days';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.calendar_today, size: 16, color: textColor),
          const SizedBox(width: 6),
          Text(
            message,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, Object error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to Load Questionnaire',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }

  int _getAnsweredCount(Section section, QuestionnaireResponseState? responseState) {
    if (section.questions == null || responseState == null) return 0;
    int count = 0;
    for (final question in section.questions!) {
      if (responseState.getResponse(question.questionKey) != null) {
        count++;
      }
    }
    return count;
  }

  bool _isSectionCompleted(Section section, QuestionnaireResponseState? responseState) {
    if (responseState == null) return false;
    return responseState.isSectionCompleted(section.sectionKey);
  }

  void _handleSectionTap(
    BuildContext context,
    WidgetRef ref,
    int sectionIndex,
    Section section,
    QuestionnaireResponseState? responseState,
  ) {
    if (section.questions == null || section.questions!.isEmpty) return;

    // Find first unanswered question in this section
    int questionIndex = 0;
    if (responseState != null) {
      for (int i = 0; i < section.questions!.length; i++) {
        if (responseState.getResponse(section.questions![i].questionKey) == null) {
          questionIndex = i;
          break;
        }
      }
    }

    // Update navigation state
    ref.read(questionnaireNavigationProvider(assignmentId: assignmentId).notifier)
      .jumpToQuestion(
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      );

    // Navigate to questionnaire screen
    Navigator.of(context).pushNamed(
      RouteNames.buildQuestionnaireQuestions(
        channelId,
        assignmentId,
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      ),
    );
  }

  void _handleStartContinue(
    BuildContext context,
    WidgetRef ref,
    dynamic assignment,
    QuestionnaireResponseState? responseState,
  ) {
    // Find first incomplete section and question
    int sectionIndex = 0;
    int questionIndex = 0;

    if (responseState != null && responseState.currentSectionResponses.isNotEmpty) {
      // Find first unanswered question
      bool found = false;
      for (int i = 0; i < assignment.visibleSections.length; i++) {
        final section = assignment.visibleSections[i];
        for (int j = 0; j < section.questions.length; j++) {
          final question = section.questions[j];
          if (responseState.getResponse(question.questionKey) == null) {
            sectionIndex = i;
            questionIndex = j;
            found = true;
            break;
          }
        }
        if (found) break;
      }
    }

    // Update navigation state
    ref.read(questionnaireNavigationProvider(assignmentId: assignmentId).notifier)
      .jumpToQuestion(
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      );

    // Navigate to questionnaire screen
    Navigator.of(context).pushNamed(
      RouteNames.buildQuestionnaireQuestions(
        channelId,
        assignmentId,
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      ),
    );
  }
}
