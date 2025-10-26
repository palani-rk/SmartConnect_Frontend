import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/assignment/assignment.dart';
import '../../data/models/template/section.dart';
import '../providers/questionnaire_provider.dart';
import '../providers/questionnaire_response_provider.dart';
import '../providers/questionnaire_navigation_provider.dart';
import '../widgets/section_review_card.dart';
import '../widgets/question_answer_card.dart';
import '../widgets/error_banner.dart';
import '../../data/exceptions/questionnaire_exceptions.dart';
import '../../../../shared/routing/route_names.dart';

/// Page 3: Review Screen
/// Purpose: Display completed sections with Q&A pairs, allow editing, provide continuation
class QuestionnaireReviewScreen extends ConsumerWidget {
  final String channelId;
  final String assignmentId;

  const QuestionnaireReviewScreen({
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

    final responseStateAsync = ref.watch(
      questionnaireResponseProvider(
        channelId: channelId,
        assignmentId: assignmentId,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Your Answers'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: assignmentAsync.when(
        data: (assignment) => responseStateAsync.when(
          data: (responseState) => _buildContent(context, ref, assignment, responseState),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => _buildError(context, error),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _buildError(context, error),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    TemplateAssignment assignment,
    QuestionnaireResponseState responseState,
  ) {
    // Get completed sections
    final completedSections = <Section>[];
    final incompleteSections = <Section>[];

    for (final section in assignment.visibleSections) {
      if (_isSectionCompleted(section, responseState)) {
        completedSections.add(section);
      } else {
        incompleteSections.add(section);
      }
    }

    // Determine next action
    final bool allSectionsCompleted = incompleteSections.isEmpty;
    final String buttonText = allSectionsCompleted
        ? 'Submit Questionnaire'
        : 'Continue to ${incompleteSections.first.title}';

    return Column(
      children: [
        // Error Banner
        ErrorBanner(
          errorMessage: responseState.error,
          onDismiss: () {
            ref.read(
              questionnaireResponseProvider(
                channelId: channelId,
                assignmentId: assignmentId,
              ).notifier
            ).clearError();
          },
        ),

        // Scrollable content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Completed Sections
                if (completedSections.isNotEmpty) ...[
                  Text(
                    'Completed Sections',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...completedSections.expand((section) {
                    return [
                      _buildCompletedSectionCard(
                        context,
                        ref,
                        section,
                        assignment,
                        responseState,
                      ),
                      const SizedBox(height: 16),
                    ];
                  }).toList(),
                ],

                // Incomplete Sections Preview
                if (incompleteSections.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Upcoming Sections',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...incompleteSections.map((section) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: _buildUpcomingSectionCard(
                        context,
                        section,
                        responseState,
                      ),
                    );
                  }).toList(),
                ],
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
                onPressed: responseState.isLoading ? null : () => _handleContinue(
                  context,
                  ref,
                  assignment,
                  allSectionsCompleted,
                  incompleteSections.isNotEmpty ? incompleteSections.first : null,
                ),
                child: responseState.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        buttonText,
                        style: const TextStyle(fontSize: 16),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletedSectionCard(
    BuildContext context,
    WidgetRef ref,
    Section section,
    TemplateAssignment assignment,
    QuestionnaireResponseState responseState,
  ) {
    final questions = section.questions ?? [];
    final sectionIndex = assignment.visibleSections.indexOf(section);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section Header
        SectionReviewCard(
          section: section,
          questionCount: questions.length,
        ),

        const SizedBox(height: 8),

        // Question-Answer Cards
        ...questions.asMap().entries.map((entry) {
          final questionIndex = entry.key;
          final question = entry.value;
          final response = responseState.getResponse(question.questionKey);

          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: QuestionAnswerCard(
              questionText: question.questionText,
              answerText: _formatAnswerValue(response?.responseValue.value),
              isRequired: question.required,
              onEdit: () => _handleEditAnswer(
                context,
                ref,
                sectionIndex,
                questionIndex,
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildUpcomingSectionCard(
    BuildContext context,
    Section section,
    QuestionnaireResponseState responseState,
  ) {
    final answeredCount = _getAnsweredCount(section, responseState);
    final totalQuestions = section.questions?.length ?? 0;

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(
              answeredCount > 0 ? Icons.edit : Icons.circle_outlined,
              color: answeredCount > 0 ? Colors.blue : Colors.grey,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    answeredCount > 0
                        ? '$answeredCount of $totalQuestions answered'
                        : 'Not started',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
              'Failed to Load Review',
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

  // Helper methods
  bool _isSectionCompleted(Section section, QuestionnaireResponseState responseState) {
    return responseState.isSectionCompleted(section.sectionKey);
  }

  int _getAnsweredCount(Section section, QuestionnaireResponseState responseState) {
    if (section.questions == null) return 0;
    int count = 0;
    for (final question in section.questions!) {
      if (responseState.getResponse(question.questionKey) != null) {
        count++;
      }
    }
    return count;
  }

  String _formatAnswerValue(dynamic value) {
    if (value == null) return 'No answer';
    if (value is List) {
      return value.join(', ');
    }
    return value.toString();
  }

  void _handleEditAnswer(
    BuildContext context,
    WidgetRef ref,
    int sectionIndex,
    int questionIndex,
  ) {
    // Update navigation to jump to this question
    ref.read(questionnaireNavigationProvider(assignmentId: assignmentId).notifier)
      .jumpToQuestion(
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      );

    // Navigate to questionnaire screen
    Navigator.of(context).pushReplacementNamed(
      RouteNames.buildQuestionnaireQuestions(
        channelId,
        assignmentId,
        sectionIndex: sectionIndex,
        questionIndex: questionIndex,
      ),
    );
  }

  Future<void> _handleContinue(
    BuildContext context,
    WidgetRef ref,
    TemplateAssignment assignment,
    bool allCompleted,
    Section? nextSection,
  ) async {
    if (allCompleted) {
      // Show confirmation dialog
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Submit Questionnaire?'),
          content: const Text(
            'Once submitted, you cannot make further changes. '
            'Are you sure you want to submit?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Submit'),
            ),
          ],
        ),
      );

      if (confirmed != true) return;

      // Submit questionnaire
      try {
        await ref.read(
          questionnaireResponseProvider(
            channelId: channelId,
            assignmentId: assignmentId,
          ).notifier
        ).submitQuestionnaire();

        if (context.mounted) {
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Questionnaire submitted successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
            ),
          );

          // Navigate back to welcome or channel list
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      } on SubmissionIncompleteException catch (e) {
        // Show dialog with missing questions
        if (context.mounted) {
          _showIncompleteDialog(context, ref, e.missingQuestions);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Submission failed: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            ),
          );
        }
      }
    } else if (nextSection != null) {
      // Find section index
      final sectionIndex = assignment.visibleSections.indexOf(nextSection);

      // Update navigation to start of next section
      ref.read(questionnaireNavigationProvider(assignmentId: assignmentId).notifier)
        .jumpToQuestion(
          sectionIndex: sectionIndex,
          questionIndex: 0,
        );

      // Navigate to questionnaire screen
      Navigator.of(context).pushReplacementNamed(
        RouteNames.buildQuestionnaireQuestions(
          channelId,
          assignmentId,
          sectionIndex: sectionIndex,
          questionIndex: 0,
        ),
      );
    }
  }

  void _showIncompleteDialog(
    BuildContext context,
    WidgetRef ref,
    List<MissingQuestion> missingQuestions,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Incomplete Questionnaire'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please answer the following required questions:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            ...missingQuestions.take(5).map((q) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                '• ${q.questionText}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            )),
            if (missingQuestions.length > 5)
              Text(
                '... and ${missingQuestions.length - 5} more',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Navigate to first missing question if needed
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
