import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/assignment/assignment.dart';
import '../../data/models/template/question.dart';
import '../../data/models/template/section.dart';
import '../providers/questionnaire_provider.dart';
import '../providers/questionnaire_response_provider.dart';
import '../providers/questionnaire_navigation_provider.dart';
import '../widgets/question_input_card.dart';
import '../widgets/error_banner.dart';
import '../../../../shared/routing/route_names.dart';

/// Page 2: Questionnaire Screen
/// Purpose: Clean, focused single-question interface
class QuestionnaireScreen extends ConsumerStatefulWidget {
  final String channelId;
  final String assignmentId;
  final int initialSectionIndex;
  final int initialQuestionIndex;

  const QuestionnaireScreen({
    super.key,
    required this.channelId,
    required this.assignmentId,
    this.initialSectionIndex = 0,
    this.initialQuestionIndex = 0,
  });

  @override
  ConsumerState<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends ConsumerState<QuestionnaireScreen> {
  dynamic _currentValue;

  @override
  void initState() {
    super.initState();

    // Initialize navigation to specified question
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(questionnaireNavigationProvider(assignmentId: widget.assignmentId).notifier)
        .jumpToQuestion(
          sectionIndex: widget.initialSectionIndex,
          questionIndex: widget.initialQuestionIndex,
        );
    });
  }

  @override
  Widget build(BuildContext context) {
    final assignmentAsync = ref.watch(
      questionnaireProvider(
        channelId: widget.channelId,
        assignmentId: widget.assignmentId,
      ),
    );

    final navigationState = ref.watch(
      questionnaireNavigationProvider(assignmentId: widget.assignmentId),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          final shouldPop = await _onWillPop(context);
          if (shouldPop && context.mounted) {
            Navigator.of(context).pop();
          }
        }
      },
      child: Scaffold(
        appBar: assignmentAsync.when(
          data: (assignment) => _buildAppBar(context, assignment, navigationState),
          loading: () => AppBar(title: const Text('Loading...')),
          error: (_, __) => AppBar(title: const Text('Questionnaire')),
        ),
        body: assignmentAsync.when(
          data: (assignment) => _buildContent(context, assignment, navigationState),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => _buildError(context, error),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
  ) {
    final currentSection = _getCurrentSection(assignment, navigationState);
    final totalSections = assignment.visibleSections.length;
    final sectionNumber = navigationState.currentSectionIndex + 1;

    final totalQuestionsInSection = currentSection?.questions?.length ?? 0;
    final questionNumber = navigationState.currentQuestionIndex + 1;

    // Calculate overall progress
    int totalQuestions = 0;
    int completedQuestions = 0;

    for (int i = 0; i < assignment.visibleSections.length; i++) {
      final section = assignment.visibleSections[i];
      totalQuestions += section.questions?.length ?? 0;

      if (i < navigationState.currentSectionIndex) {
        completedQuestions += section.questions?.length ?? 0;
      } else if (i == navigationState.currentSectionIndex) {
        completedQuestions += navigationState.currentQuestionIndex;
      }
    }

    final progressValue = totalQuestions > 0 ? completedQuestions / totalQuestions : 0.0;

    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Section $sectionNumber of $totalSections: ${currentSection?.title ?? ""}',
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            'Question $questionNumber of $totalQuestionsInSection',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          ),
        ],
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => _onWillPop(context),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4.0),
        child: LinearProgressIndicator(
          value: progressValue,
          backgroundColor: Colors.grey.shade200,
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
  ) {
    final currentSection = _getCurrentSection(assignment, navigationState);
    final currentQuestion = _getCurrentQuestion(assignment, navigationState);

    if (currentSection == null || currentQuestion == null) {
      return Center(
        child: Text(
          'No questions available',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      );
    }

    final responseStateAsync = ref.watch(
      questionnaireResponseProvider(
        channelId: widget.channelId,
        assignmentId: widget.assignmentId,
      ),
    );

    final responseState = responseStateAsync.valueOrNull;

    // Get existing response if available (only set _currentValue if it's null)
    final existingResponse = responseState?.getResponse(currentQuestion.questionKey);
    _currentValue ??= existingResponse?.responseValue.value;

    final totalQuestionsInSection = currentSection.questions?.length ?? 0;
    final questionNumber = navigationState.currentQuestionIndex + 1;
    final isLastQuestion = navigationState.currentQuestionIndex == totalQuestionsInSection - 1;
    final isLastSection = navigationState.currentSectionIndex == assignment.visibleSections.length - 1;

    // Determine button text based on edit mode and question position
    final isEditMode = responseState?.isSectionCompleted(currentSection.sectionKey) ?? false;
    String submitButtonText;
    if (isEditMode) {
      submitButtonText = 'Update';
    } else if (isLastQuestion) {
      submitButtonText = 'Complete Section';
    } else {
      submitButtonText = 'Next';
    }

    final isLoading = responseState?.isLoading ?? false;

    return Column(
      children: [
        // Error Banner
        ErrorBanner(
          errorMessage: responseState?.error,
          onDismiss: () {
            ref.read(
              questionnaireResponseProvider(
                channelId: widget.channelId,
                assignmentId: widget.assignmentId,
              ).notifier
            ).clearError();
          },
        ),

        // Main Content Area - Centered Question
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: QuestionInputCard(
                question: currentQuestion,
                currentValue: _currentValue,
                currentQuestionNumber: questionNumber,
                totalQuestions: totalQuestionsInSection,
                onChanged: (value) {
                  setState(() {
                    _currentValue = value;
                  });
                },
                onSubmit: isLoading ? null : () => _handleSubmitAnswer(
                  context,
                  assignment,
                  navigationState,
                  currentSection,
                  currentQuestion,
                  isLastQuestion,
                  isLastSection,
                ),
                submitButtonText: isLoading ? 'Saving...' : submitButtonText,
              ),
            ),
          ),
        ),

        // Previous Button (Optional Navigation Helper)
        if (navigationState.navigationHistory.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextButton(
              onPressed: () => _handlePreviousQuestion(),
              child: const Text('Previous'),
            ),
          ),
      ],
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

  Section? _getCurrentSection(
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
  ) {
    if (navigationState.currentSectionIndex >= assignment.visibleSections.length) {
      return null;
    }
    return assignment.visibleSections[navigationState.currentSectionIndex];
  }

  Question? _getCurrentQuestion(
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
  ) {
    final section = _getCurrentSection(assignment, navigationState);
    if (section == null || section.questions == null) return null;
    if (navigationState.currentQuestionIndex >= section.questions!.length) {
      return null;
    }
    return section.questions![navigationState.currentQuestionIndex];
  }

  bool _validateAnswer(dynamic value, Question question) {
    // Check if question is required and value is empty
    if (question.required == true) {
      if (value == null) return false;
      if (value is String && value.trim().isEmpty) return false;
      if (value is List && value.isEmpty) return false;
    }
    return true;
  }

  Future<void> _handleSubmitAnswer(
    BuildContext context,
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
    Section currentSection,
    Question currentQuestion,
    bool isLastQuestion,
    bool isLastSection,
  ) async {
    // Validate answer
    if (!_validateAnswer(_currentValue, currentQuestion)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please provide an answer to this required question.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Save answer (handles both new and edit mode internally)
      await ref.read(
        questionnaireResponseProvider(
          channelId: widget.channelId,
          assignmentId: widget.assignmentId,
        ).notifier
      ).answerQuestion(
        sectionKey: currentSection.sectionKey,
        questionKey: currentQuestion.questionKey,
        value: _currentValue,
      );

      // Check if we're in edit mode
      final responseState = ref.read(
        questionnaireResponseProvider(
          channelId: widget.channelId,
          assignmentId: widget.assignmentId,
        )
      ).value;

      final isEditMode = responseState?.completedSections.contains(
        currentSection.sectionKey
      ) ?? false;

      if (isEditMode) {
        // Editing a completed section - return to review
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Answer updated successfully'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pushReplacementNamed(
            RouteNames.buildQuestionnaireReview(widget.channelId, widget.assignmentId),
          );
        }
      } else {
        // Normal flow - completing section for first time
        if (isLastQuestion) {
          // Complete section and save to server
          await ref.read(
            questionnaireResponseProvider(
              channelId: widget.channelId,
              assignmentId: widget.assignmentId,
            ).notifier
          ).completeSection(currentSection.sectionKey);

          if (context.mounted) {
            Navigator.of(context).pushReplacementNamed(
              RouteNames.buildQuestionnaireReview(widget.channelId, widget.assignmentId),
            );
          }
        } else {
          // Move to next question
          _navigateNext(assignment, navigationState);
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  void _navigateNext(
    TemplateAssignment assignment,
    QuestionnaireNavigationState navigationState,
  ) {
    final totalQuestionsInSection = _getCurrentSection(assignment, navigationState)?.questions?.length ?? 0;
    final totalSections = assignment.visibleSections.length;

    ref.read(questionnaireNavigationProvider(assignmentId: widget.assignmentId).notifier)
      .nextQuestion(
        totalQuestionsInSection: totalQuestionsInSection,
        totalSections: totalSections,
      );

    // Reset current value for next question
    setState(() {
      _currentValue = null;
    });
  }

  void _handlePreviousQuestion() {
    ref.read(questionnaireNavigationProvider(assignmentId: widget.assignmentId).notifier)
      .previousQuestion();

    // Reset current value
    setState(() {
      _currentValue = null;
    });
  }

  Future<bool> _onWillPop(BuildContext context) async {
    final responseState = ref.read(
      questionnaireResponseProvider(
        channelId: widget.channelId,
        assignmentId: widget.assignmentId,
      ),
    ).valueOrNull;

    if (responseState == null || responseState.currentSectionResponses.isEmpty) {
      return true; // Allow back if no responses
    }

    // Show confirmation dialog
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exit Questionnaire?'),
        content: const Text(
          'Your progress will be saved, but you will return to the previous screen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Exit'),
          ),
        ],
      ),
    );

    return shouldExit ?? false;
  }
}
