import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'questionnaire_navigation_provider.freezed.dart';
part 'questionnaire_navigation_provider.g.dart';

/// Represents a point in navigation history
@freezed
class NavigationPoint with _$NavigationPoint {
  const factory NavigationPoint({
    required int sectionIndex,
    required int questionIndex,
  }) = _NavigationPoint;
}

/// State model for questionnaire navigation
@freezed
class QuestionnaireNavigationState with _$QuestionnaireNavigationState {
  const factory QuestionnaireNavigationState({
    required int currentSectionIndex,
    required int currentQuestionIndex,
    required List<NavigationPoint> navigationHistory,
  }) = _QuestionnaireNavigationState;
}

/// Provider for tracking current question, section, and navigation history
@riverpod
class QuestionnaireNavigation extends _$QuestionnaireNavigation {
  @override
  QuestionnaireNavigationState build({
    required String assignmentId,
  }) {
    return const QuestionnaireNavigationState(
      currentSectionIndex: 0,
      currentQuestionIndex: 0,
      navigationHistory: [],
    );
  }

  /// Move to next question
  void nextQuestion({
    required int totalQuestionsInSection,
    required int totalSections,
  }) {
    _addToHistory();

    if (state.currentQuestionIndex + 1 < totalQuestionsInSection) {
      // Next question in current section
      state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
      );
    } else if (state.currentSectionIndex + 1 < totalSections) {
      // Next section, first question
      state = state.copyWith(
        currentSectionIndex: state.currentSectionIndex + 1,
        currentQuestionIndex: 0,
      );
    }
    // If last question of last section, stay (completion handled separately)
  }

  /// Move to previous question
  void previousQuestion() {
    if (state.navigationHistory.isNotEmpty) {
      final previous = state.navigationHistory.last;
      state = state.copyWith(
        currentSectionIndex: previous.sectionIndex,
        currentQuestionIndex: previous.questionIndex,
        navigationHistory: state.navigationHistory.sublist(
          0,
          state.navigationHistory.length - 1,
        ),
      );
    }
  }

  /// Jump to specific question (for editing)
  void jumpToQuestion({
    required int sectionIndex,
    required int questionIndex,
  }) {
    _addToHistory();
    state = state.copyWith(
      currentSectionIndex: sectionIndex,
      currentQuestionIndex: questionIndex,
    );
  }

  /// Reset to beginning
  void reset() {
    state = const QuestionnaireNavigationState(
      currentSectionIndex: 0,
      currentQuestionIndex: 0,
      navigationHistory: [],
    );
  }

  /// Add current position to navigation history
  void _addToHistory() {
    state = state.copyWith(
      navigationHistory: [
        ...state.navigationHistory,
        NavigationPoint(
          sectionIndex: state.currentSectionIndex,
          questionIndex: state.currentQuestionIndex,
        ),
      ],
    );
  }
}
