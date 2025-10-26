import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smartconnect_flutter/features/questionnaire/data/openapi_generated/responses/lib/questionnaire_responses_api.dart';
import 'package:smartconnect_flutter/features/questionnaire/data/services/questionnaire_response_service_provider.dart';
import 'package:smartconnect_flutter/features/questionnaire/presentation/providers/questionnaire_provider.dart';
import 'package:smartconnect_flutter/features/questionnaire/data/exceptions/questionnaire_exceptions.dart';
import 'package:smartconnect_flutter/features/questionnaire/data/models/assignment/assignment.dart';

part 'questionnaire_response_provider.freezed.dart';
part 'questionnaire_response_provider.g.dart';

/// State model for questionnaire responses using OpenAPI DTOs directly
@freezed
class QuestionnaireResponseState with _$QuestionnaireResponseState {
  const factory QuestionnaireResponseState({
    required String assignmentId,
    required String channelId,

    // Current section responses (in-memory) - using OpenAPI DTOs
    required BuiltList<QuestionResponseDto> currentSectionResponses,

    // Completed sections (saved to server)
    required Set<String> completedSections,

    // Loading state
    @Default(false) bool isLoading,
    String? error,
  }) = _QuestionnaireResponseState;
}

/// Helper extension for convenient DTO access
extension QuestionnaireResponseStateX on QuestionnaireResponseState {
  /// Get response by question key
  QuestionResponseDto? getResponse(String questionKey) {
    try {
      return currentSectionResponses.firstWhere(
        (r) => r.questionKey == questionKey,
      );
    } catch (_) {
      return null;
    }
  }

  /// Filter responses for a specific section
  BuiltList<QuestionResponseDto> getResponsesForSection(String sectionKey) {
    return currentSectionResponses
        .where((r) => r.sectionKey == sectionKey)
        .toBuiltList();
  }

  /// Check if section is completed (saved to server)
  bool isSectionCompleted(String sectionKey) {
    return completedSections.contains(sectionKey);
  }
}

/// Provider for managing user responses
/// Phase 3: Full server integration with async build and state management
@riverpod
class QuestionnaireResponse extends _$QuestionnaireResponse {
  @override
  Future<QuestionnaireResponseState> build({
    required String channelId,
    required String assignmentId,
  }) async {
    // Load existing responses from server
    final service = ref.read(questionnaireResponseServiceProvider);
    final assignment = await ref.read(
      questionnaireProvider(channelId: channelId, assignmentId: assignmentId).future,
    );

    final sectionKeys = assignment.visibleSections
        .map((s) => s.sectionKey)
        .toList();

    try {
      final savedResponses = await service.loadResponses(
        channelId: channelId,
        assignmentId: assignmentId,
        sectionKeys: sectionKeys,
      );

      return QuestionnaireResponseState(
        assignmentId: assignmentId,
        channelId: channelId,
        currentSectionResponses: BuiltList<QuestionResponseDto>(),
        completedSections: savedResponses.keys.toSet(),
        isLoading: false,
        error: null,
      );
    } catch (e) {
      // Return initial state with error
      return QuestionnaireResponseState(
        assignmentId: assignmentId,
        channelId: channelId,
        currentSectionResponses: BuiltList<QuestionResponseDto>(),
        completedSections: {},
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Answer a question
  /// - If section is NEW: Save to in-memory state only
  /// - If section is COMPLETED: Save to in-memory AND server immediately
  Future<void> answerQuestion({
    required String sectionKey,
    required String questionKey,
    required dynamic value,
  }) async {
    final current = state.valueOrNull;
    if (current == null) return;

    // Check if editing a completed section
    final isEditingCompletedSection = current.completedSections.contains(sectionKey);

    // Create QuestionResponseDto for in-memory storage
    final jsonValue = JsonObject(value);
    final newResponse = QuestionResponseDto((b) => b
      ..id = 'temp-${DateTime.now().millisecondsSinceEpoch}'
      ..questionKey = questionKey
      ..sectionKey = sectionKey
      ..responseValue = jsonValue
      ..answeredAt = DateTime.now()
      ..updatedAt = DateTime.now());

    // Update in-memory state
    final updatedResponses = current.currentSectionResponses
        .where((r) => r.questionKey != questionKey)
        .toList()
      ..add(newResponse);

    state = AsyncData(current.copyWith(
      currentSectionResponses: BuiltList<QuestionResponseDto>(updatedResponses),
      error: null, // Clear previous errors
    ));

    // If editing a completed section, save individual question immediately
    if (isEditingCompletedSection) {
      try {
        final service = ref.read(questionnaireResponseServiceProvider);
        await service.updateQuestionResponse(
          channelId: current.channelId,
          assignmentId: current.assignmentId,
          sectionKey: sectionKey,
          questionKey: questionKey,
          value: value,
        );
      } catch (e) {
        // Set error but keep the in-memory change
        state = AsyncData(current.copyWith(
          currentSectionResponses: BuiltList<QuestionResponseDto>(updatedResponses),
          error: 'Failed to save: ${e.toString()}',
        ));
        rethrow; // Let UI handle error
      }
    }
  }

  /// Mark section as complete and save to server
  /// Called when user answers last question in section
  Future<void> completeSection(String sectionKey) async {
    final current = state.valueOrNull;
    if (current == null) return;

    // Set loading state
    state = AsyncData(current.copyWith(isLoading: true, error: null));

    try {
      final service = ref.read(questionnaireResponseServiceProvider);

      // Filter responses for this section only
      final sectionResponses = current.currentSectionResponses
          .where((r) => r.sectionKey == sectionKey)
          .toBuiltList();

      // Validate we have responses
      if (sectionResponses.isEmpty) {
        throw ResponseValidationException(
          message: 'No responses to save for section $sectionKey',
          questionKey: '',
          validationRule: 'non-empty',
        );
      }

      // Save to server
      await service.saveSection(
        channelId: current.channelId,
        assignmentId: current.assignmentId,
        sectionKey: sectionKey,
        questionResponses: sectionResponses,
      );

      // Update state: mark section complete, clear current responses
      state = AsyncData(current.copyWith(
        completedSections: {...current.completedSections, sectionKey},
        currentSectionResponses: BuiltList<QuestionResponseDto>(),
        isLoading: false,
      ));
    } catch (e) {
      // Set error state but keep responses in memory
      state = AsyncData(current.copyWith(
        isLoading: false,
        error: 'Failed to save section: ${e.toString()}',
      ));
      rethrow; // Let UI handle error
    }
  }

  /// Final submission of questionnaire
  /// Validates all sections complete before submitting
  Future<void> submitQuestionnaire() async {
    final current = state.valueOrNull;
    if (current == null) return;

    // Set loading state
    state = AsyncData(current.copyWith(isLoading: true, error: null));

    try {
      final service = ref.read(questionnaireResponseServiceProvider);

      // Submit to server (backend validates completeness)
      await service.submitQuestionnaire(
        channelId: current.channelId,
        assignmentId: current.assignmentId,
      );

      // Success - clear loading state
      state = AsyncData(current.copyWith(isLoading: false));
    } on SubmissionIncompleteException catch (e) {
      // Special handling for incomplete submissions
      state = AsyncData(current.copyWith(
        isLoading: false,
        error: e.message,
      ));
      rethrow; // UI will show dialog with missing questions
    } catch (e) {
      state = AsyncData(current.copyWith(
        isLoading: false,
        error: 'Submission failed: ${e.toString()}',
      ));
      rethrow;
    }
  }

  /// Get response for a specific question (returns null if not found)
  QuestionResponseDto? getResponseForQuestion(String questionKey) {
    try {
      return state.valueOrNull?.currentSectionResponses.firstWhere(
        (r) => r.questionKey == questionKey,
      );
    } catch (_) {
      return null;
    }
  }

  /// Check if section is completed (saved to server)
  bool isSectionCompleted(String sectionKey) {
    return state.valueOrNull?.completedSections.contains(sectionKey) ?? false;
  }

  /// Get all responses for a specific section
  BuiltList<QuestionResponseDto> getSectionResponses(String sectionKey) {
    final allResponses = state.valueOrNull?.currentSectionResponses ?? BuiltList<QuestionResponseDto>();
    return allResponses.where((r) => r.sectionKey == sectionKey).toBuiltList();
  }

  /// Clear error state
  void clearError() {
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(current.copyWith(error: null));
    }
  }

  /// Clear all responses (for testing/reset)
  void clearAll() {
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(QuestionnaireResponseState(
        assignmentId: current.assignmentId,
        channelId: current.channelId,
        currentSectionResponses: BuiltList<QuestionResponseDto>(),
        completedSections: {},
      ));
    }
  }
}
