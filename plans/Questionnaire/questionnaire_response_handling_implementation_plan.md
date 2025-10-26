# Questionnaire Response Handling - Implementation Plan

## Document Information
- **Version**: 1.1
- **Last Updated**: 2025-01-24
- **Status**: In Progress
- **Estimated Total Effort**: 10-13 hours (reduced from 12-16 hours by removing mapper layer)
- **Change Log**: v1.1 - Simplified to use OpenAPI DTOs directly (removed mapper tasks, reduced Phase 1 & 2 time)

---

## Overall Progress

**Status**: 🔴 Not Started
**Completion**: 0% (0/5 phases complete)

| Phase | Status | Completion | Estimated | Actual |
|-------|--------|------------|-----------|--------|
| Phase 1: Foundation | 🔴 Not Started | 0% | 1.5-2 hours | - |
| Phase 2: Service Layer | 🔴 Not Started | 0% | 2-2.5 hours | - |
| Phase 3: State Management | 🔴 Not Started | 0% | 2-3 hours | - |
| Phase 4: UI Integration | 🔴 Not Started | 0% | 3-4 hours | - |
| Phase 5: Testing & Polish | 🔴 Not Started | 0% | 1-2 hours | - |

**Legend:**
- 🔴 Not Started
- 🟡 In Progress
- 🟢 Complete
- ⚠️ Blocked

---

## Phase 1: Foundation & Setup

**Status**: 🔴 Not Started
**Duration**: 1.5-2 hours (simplified - no mapper layer)
**Completion**: 0/3 tasks

### Objectives
- Verify OpenAPI client generation
- Update state model to use DTOs directly
- Establish error handling patterns
- **REMOVED**: DTO mapper creation (using DTOs directly)

### Tasks

#### 1.1 Verify OpenAPI Client Generation ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 30 minutes

**Checklist:**
- [ ] Verify `lib/features/questionnaire/data/openapi_generated/responses/` exists
- [ ] Check generated APIs are up to date:
  - [ ] `QuestionnaireResponsesIndividualQuestionsApi`
  - [ ] `QuestionnaireResponsesSectionBasedApi`
  - [ ] `QuestionnaireResponsesSubmissionsApi`
- [ ] Verify DTO models exist:
  - [ ] `SaveSectionResponseDto`
  - [ ] `QuestionResponseInputDto`
  - [ ] `SubmissionResponseDto`
  - [ ] `IncompleteSubmissionErrorDto`
- [ ] Test compilation: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] Document any issues with OpenAPI spec (especially `saveQuestionResponse` endpoint body parameter)

**Completion Criteria:**
- ✅ All OpenAPI clients compile without errors
- ✅ Sample API call can be made (mock or dev server)

**Notes:**
```
# If regeneration needed:
cd lib/features/questionnaire/data/openapi_generated/responses
# Run OpenAPI generator command (document here)
```

---

#### 1.2 Update QuestionnaireResponseState Model ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**File**: `lib/features/questionnaire/presentation/providers/questionnaire_response_provider.dart`

**Changes:**
```dart
// Import OpenAPI DTOs
import 'package:built_collection/built_collection.dart';
import '../../data/openapi_generated/responses/lib/questionnaire_responses_api.dart';

@freezed
class QuestionnaireResponseState with _$QuestionnaireResponseState {
  const factory QuestionnaireResponseState({
    required String assignmentId,
    required String channelId,  // NEW

    // Use OpenAPI DTOs directly (no custom domain model)
    required BuiltList<QuestionResponseDto> currentSectionResponses,  // CHANGED type
    required Set<String> completedSections,  // CHANGED from Map to Set

    @Default(false) bool isLoading,  // NEW
    String? error,  // NEW
  }) = _QuestionnaireResponseState;
}

// Add helper extension for convenient access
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
}
```

**Checklist:**
- [ ] Add imports for `built_collection` and OpenAPI DTOs
- [ ] Add `channelId` field
- [ ] Change `currentSectionResponses` type to `BuiltList<QuestionResponseDto>`
- [ ] Change `completedSections` from `Map<String, DateTime>` to `Set<String>`
- [ ] Add `isLoading` field with default `false`
- [ ] Add optional `error` field
- [ ] Remove old `responses` field (renamed)
- [ ] Add helper extension methods for convenient DTO access
- [ ] Run code generation: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] Fix compilation errors in existing code

**Completion Criteria:**
- ✅ Model compiles without errors
- ✅ Generated `.freezed.dart` file updated
- ✅ Helper extension methods work correctly
- ✅ BuiltList operations compile

---

#### 1.3 Create Response-Specific Exceptions ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 30 minutes

**File**: `lib/features/questionnaire/data/exceptions/questionnaire_exceptions.dart` (UPDATE)

**Add New Exceptions:**
```dart
// Add to existing file

/// Thrown when response save operation fails
class ResponseSaveException extends QuestionnaireException {
  final String sectionKey;
  final List<String> questionKeys;

  ResponseSaveException({
    required String message,
    required this.sectionKey,
    this.questionKeys = const [],
  }) : super(message: message);
}

/// Thrown when submission is incomplete
class SubmissionIncompleteException extends QuestionnaireException {
  final List<MissingQuestion> missingQuestions;

  SubmissionIncompleteException({
    required String message,
    required this.missingQuestions,
  }) : super(message: message);
}

/// Represents a missing required question
class MissingQuestion {
  final String sectionKey;
  final String questionKey;
  final String questionText;

  MissingQuestion({
    required this.sectionKey,
    required this.questionKey,
    required this.questionText,
  });

  factory MissingQuestion.fromDto(MissingRequiredQuestionDto dto) {
    return MissingQuestion(
      sectionKey: dto.sectionKey,
      questionKey: dto.questionKey,
      questionText: dto.questionText,
    );
  }
}

/// Thrown when response validation fails
class ResponseValidationException extends QuestionnaireException {
  final String questionKey;
  final String validationRule;

  ResponseValidationException({
    required String message,
    required this.questionKey,
    required this.validationRule,
  }) : super(message: message);
}
```

**Checklist:**
- [ ] Add `ResponseSaveException` class
- [ ] Add `SubmissionIncompleteException` class
- [ ] Add `MissingQuestion` helper class
- [ ] Add `ResponseValidationException` class
- [ ] Add factory methods for DTO conversion
- [ ] Update exports in exception barrel file

**Completion Criteria:**
- ✅ All exception classes compile
- ✅ Can be thrown and caught in try-catch blocks
- ✅ Contain relevant debugging information

---

### Phase 1 Completion Checklist

- [ ] All 3 tasks completed
- [ ] Code compiles without errors
- [ ] No breaking changes to existing code
- [ ] OpenAPI clients verified working
- [ ] Documentation updated

**Sign-off**: _______________ Date: ___________

---

## Phase 2: Service Layer Implementation

**Status**: 🔴 Not Started
**Duration**: 2-2.5 hours (simplified - no DTO transformation)
**Completion**: 0/5 tasks

### Objectives
- Implement `QuestionnaireResponseService` with direct DTO usage
- Integrate with OpenAPI clients (no transformation layer)
- Add comprehensive error handling
- Create service provider for Riverpod

### Tasks

#### 2.1 Create QuestionnaireResponseService Class ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 2 hours

**File**: `lib/features/questionnaire/data/services/questionnaire_response_service.dart` (NEW)

**Implementation Structure:**
```dart
import 'package:dio/dio.dart';
import 'package:built_collection/built_collection.dart';
import '../../../../core/network/dio_client.dart';
import '../openapi_generated/responses/lib/questionnaire_responses_api.dart';
import '../exceptions/questionnaire_exceptions.dart';

class QuestionnaireResponseService {
  final QuestionnaireResponsesIndividualQuestionsApi _individualApi;
  final QuestionnaireResponsesSectionBasedApi _sectionApi;
  final QuestionnaireResponsesSubmissionsApi _submissionApi;
  final Serializers _serializers;

  QuestionnaireResponseService({required DioClient dioClient})
      : _individualApi = QuestionnaireResponsesIndividualQuestionsApi(
          dioClient.dio,
          standardSerializers,
        ),
        _sectionApi = QuestionnaireResponsesSectionBasedApi(
          dioClient.dio,
          standardSerializers,
        ),
        _submissionApi = QuestionnaireResponsesSubmissionsApi(
          dioClient.dio,
          standardSerializers,
        ),
        _serializers = standardSerializers;

  // Methods implemented in subtasks below
  // NOTE: No mapper imports - using DTOs directly!
}
```

**Checklist:**
- [ ] Create new service file
- [ ] Add constructor with DioClient dependency
- [ ] Initialize all 3 OpenAPI clients
- [ ] Add proper imports
- [ ] Add class-level documentation

**Completion Criteria:**
- ✅ File compiles without errors
- ✅ Can be instantiated with DioClient

---

#### 2.2 Implement loadResponses() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**Add to Service Class:**
```dart
/// Load existing response data for all sections
/// Returns DTOs directly - no transformation!
/// Silently skips sections with no saved data (404)
Future<Map<String, SectionResponseDto>> loadResponses({
  required String channelId,
  required String assignmentId,
  required List<String> sectionKeys,
}) async {
  final Map<String, SectionResponseDto> responses = {};

  for (final sectionKey in sectionKeys) {
    try {
      final response = await _sectionApi.sectionResponsesControllerGetSectionStatus(
        channelId: channelId,
        assignmentId: assignmentId,
        sectionKey: sectionKey,
      );

      if (response.data != null) {
        // Return DTO directly - no mapping needed!
        responses[sectionKey] = response.data!;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // Section not yet answered - expected, continue
        continue;
      } else if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
        throw AuthException(message: 'Unauthorized access to questionnaire');
      } else {
        throw ServerException(
          message: 'Failed to load section $sectionKey',
          statusCode: e.response?.statusCode,
        );
      }
    }
  }

  return responses;
}
```

**Checklist:**
- [ ] Implement method signature (returns `Map<String, SectionResponseDto>`)
- [ ] Add for-loop to iterate sections
- [ ] Call OpenAPI `getSectionStatus` for each section
- [ ] **Return DTO directly** (no mapper needed!)
- [ ] Handle 404 as normal (skip section)
- [ ] Handle 401/403 with AuthException
- [ ] Handle 500 with ServerException
- [ ] Add method documentation
- [ ] Add logging statements (optional)

**Testing:**
- [ ] Test with all sections unanswered (empty map)
- [ ] Test with some sections answered
- [ ] Test with all sections answered
- [ ] Test network error handling
- [ ] Test authentication error

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Returns correct data structure
- ✅ Handles all error scenarios gracefully

---

#### 2.3 Implement saveSection() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 30 minutes (reduced - no DTO transformation)

**Add to Service Class:**
```dart
/// Save all responses for a completed section
/// Accepts DTOs directly - minimal transformation
Future<void> saveSection({
  required String channelId,
  required String assignmentId,
  required String sectionKey,
  required BuiltList<QuestionResponseDto> questionResponses,
}) async {
  // Validation
  if (questionResponses.isEmpty) {
    throw ResponseValidationException(
      message: 'Cannot save empty section',
      questionKey: '',
      validationRule: 'non-empty',
    );
  }

  try {
    // Simple conversion: QuestionResponseDto → QuestionResponseInputDto
    // Just extract the fields we need for the request
    final inputDtos = questionResponses.map((dto) =>
      QuestionResponseInputDto((b) => b
        ..questionKey = dto.questionKey
        ..value = dto.responseValue  // Direct passthrough
      )
    ).toBuiltList();

    final saveDto = SaveSectionResponseDto((b) => b
      ..responses = ListBuilder(inputDtos)
    );

    // Call API
    final response = await _sectionApi.sectionResponsesControllerSaveSectionResponses(
      channelId: channelId,
      assignmentId: assignmentId,
      sectionKey: sectionKey,
      saveSectionResponseDto: saveDto,
    );

    // Validate response
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ResponseSaveException(
        message: 'Failed to save section',
        sectionKey: sectionKey,
        questionKeys: questionResponses.map((r) => r.questionKey).toList(),
      );
    }
  } on DioException catch (e) {
    if (e.response?.statusCode == 400) {
      throw ResponseValidationException(
        message: e.response?.data['message'] ?? 'Invalid response data',
        questionKey: '',
        validationRule: 'server-validation',
      );
    } else if (e.response?.statusCode == 410) {
      throw QuestionnaireExpiredException(
        message: 'Questionnaire has expired',
        assignmentId: assignmentId,
      );
    }
    throw ResponseSaveException(
      message: 'Failed to save section: ${e.message}',
      sectionKey: sectionKey,
      questionKeys: questionResponses.map((r) => r.questionKey).toList(),
    );
  }
}
```

**Checklist:**
- [ ] Implement method signature (accepts `BuiltList<QuestionResponseDto>`)
- [ ] Add validation for empty responses
- [ ] Simple DTO conversion (QuestionResponseDto → QuestionResponseInputDto)
- [ ] Call OpenAPI `saveSectionResponses`
- [ ] Handle 200/201 success responses
- [ ] Handle 400 validation errors
- [ ] Handle 410 expired errors
- [ ] Handle generic errors
- [ ] Add method documentation

**Testing:**
- [ ] Test successful save
- [ ] Test empty responses (should throw)
- [ ] Test validation error from server
- [ ] Test expired questionnaire
- [ ] Test network error

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Successfully saves valid data
- ✅ Properly handles all error cases

---

#### 2.4 Implement updateQuestionResponse() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**Add to Service Class:**
```dart
/// Update individual question response
/// Used for editing previously completed sections
Future<void> updateQuestionResponse({
  required String channelId,
  required String assignmentId,
  required String sectionKey,
  required String questionKey,
  required dynamic value,
}) async {
  try {
    // Note: Check OpenAPI spec - this endpoint may need a body parameter
    // Current spec shows no body, which seems incorrect for a POST

    // Attempt 1: If endpoint accepts body
    final response = await _individualApi.questionResponsesControllerSaveQuestionResponse(
      channelId: channelId,
      assignmentId: assignmentId,
      sectionKey: sectionKey,
      questionKey: questionKey,
      // May need to add: value: JsonObject(value)
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ResponseSaveException(
        message: 'Failed to update question',
        sectionKey: sectionKey,
        questionKeys: [questionKey],
      );
    }
  } on DioException catch (e) {
    if (e.response?.statusCode == 404) {
      throw QuestionnaireNotFoundException(
        message: 'Question not found',
        assignmentId: assignmentId,
      );
    }
    throw ResponseSaveException(
      message: 'Failed to update question: ${e.message}',
      sectionKey: sectionKey,
      questionKeys: [questionKey],
    );
  }
}
```

**Checklist:**
- [ ] Implement method signature
- [ ] Call OpenAPI `saveQuestionResponse`
- [ ] **VERIFY**: Check if endpoint accepts body parameter (check with backend team)
- [ ] Handle 200/201 success
- [ ] Handle 404 not found
- [ ] Handle generic errors
- [ ] Add method documentation
- [ ] Add TODO comment if spec needs fixing

**Testing:**
- [ ] Test successful update
- [ ] Test updating non-existent question
- [ ] Test with various value types
- [ ] Verify actual API behavior matches spec

**Completion Criteria:**
- ✅ Method implemented (even if spec unclear)
- ✅ API behavior documented
- ✅ Issues flagged to backend team if needed

---

#### 2.5 Implement submitQuestionnaire() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**Add to Service Class:**
```dart
/// Final submission of completed questionnaire
/// Validates all sections are complete server-side
/// Returns submission confirmation
Future<SubmissionResponseDto> submitQuestionnaire({
  required String channelId,
  required String assignmentId,
}) async {
  try {
    final response = await _submissionApi.submissionsControllerSubmitQuestionnaire(
      channelId: channelId,
      assignmentId: assignmentId,
    );

    if (response.data == null) {
      throw ServerException(
        message: 'Submission failed - no response data',
        statusCode: response.statusCode,
      );
    }

    return response.data!;
  } on DioException catch (e) {
    if (e.response?.statusCode == 400) {
      // Parse incomplete submission error
      try {
        final errorDto = _serializers.deserialize(
          e.response?.data,
          specifiedType: const FullType(IncompleteSubmissionErrorDto),
        ) as IncompleteSubmissionErrorDto?;

        if (errorDto != null) {
          final missingQuestions = errorDto.missingQuestions
              .map((dto) => MissingQuestion.fromDto(dto))
              .toList();

          throw SubmissionIncompleteException(
            message: 'Cannot submit: ${missingQuestions.length} required questions unanswered',
            missingQuestions: missingQuestions,
          );
        }
      } catch (_) {
        // Fall through to generic error
      }

      throw ResponseValidationException(
        message: e.response?.data['message'] ?? 'Submission validation failed',
        questionKey: '',
        validationRule: 'submission',
      );
    } else if (e.response?.statusCode == 410) {
      throw QuestionnaireExpiredException(
        message: 'Questionnaire has expired',
        assignmentId: assignmentId,
      );
    } else if (e.response?.statusCode == 409) {
      throw QuestionnaireException(
        message: 'Questionnaire already submitted',
      );
    }

    throw ServerException(
      message: 'Submission failed: ${e.message}',
      statusCode: e.response?.statusCode,
    );
  }
}
```

**Checklist:**
- [ ] Implement method signature
- [ ] Call OpenAPI `submitQuestionnaire`
- [ ] Handle successful submission (return DTO)
- [ ] Parse 400 incomplete submission error
- [ ] Convert DTO to domain exceptions
- [ ] Handle 410 expired
- [ ] Handle 409 already submitted
- [ ] Handle generic errors
- [ ] Add method documentation

**Testing:**
- [ ] Test successful submission
- [ ] Test incomplete submission (parse error DTO)
- [ ] Test expired questionnaire
- [ ] Test already submitted
- [ ] Test network error

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Returns submission DTO on success
- ✅ Properly parses and throws SubmissionIncompleteException

---

#### 2.6 Create Service Provider ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 15 minutes

**File**: `lib/features/questionnaire/presentation/providers/questionnaire_response_provider.dart` (UPDATE)

**Add Provider:**
```dart
// Add to top of file with other providers

@riverpod
QuestionnaireResponseService questionnaireResponseService(
  QuestionnaireResponseServiceRef ref,
) {
  return QuestionnaireResponseService(
    dioClient: ref.read(dioClientProvider),
  );
}
```

**Checklist:**
- [ ] Add provider annotation
- [ ] Create provider function
- [ ] Inject DioClient dependency
- [ ] Run code generation
- [ ] Verify provider can be accessed in other code

**Completion Criteria:**
- ✅ Provider compiles without errors
- ✅ Can be read in other providers/widgets

---

### Phase 2 Completion Checklist

- [ ] All 5 tasks completed
- [ ] Service class fully implemented
- [ ] All methods tested manually
- [ ] Error handling comprehensive
- [ ] Provider registered with Riverpod

**Sign-off**: _______________ Date: ___________

---

## Phase 3: State Management Enhancement

**Status**: 🔴 Not Started
**Duration**: 2-3 hours
**Completion**: 0/4 tasks

### Objectives
- Enhance `QuestionnaireResponseProvider` with server sync
- Implement answer capture and section completion logic
- Add edit mode detection
- Handle loading and error states

### Tasks

#### 3.1 Update Provider Build Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**File**: `lib/features/questionnaire/presentation/providers/questionnaire_response_provider.dart`

**Replace Existing Build Method:**
```dart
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
      questionnaireProvider(channelId: channelId, assignmentId: assignmentId).future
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
        currentSectionResponses: {},
        completedSections: savedResponses.keys.toSet(),
        isLoading: false,
        error: null,
      );
    } catch (e) {
      // Return initial state with error
      return QuestionnaireResponseState(
        assignmentId: assignmentId,
        channelId: channelId,
        currentSectionResponses: {},
        completedSections: {},
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}
```

**Checklist:**
- [ ] Update build method signature with channelId parameter
- [ ] Load questionnaire assignment to get section keys
- [ ] Call service.loadResponses()
- [ ] Extract completedSections from response map
- [ ] Initialize with empty currentSectionResponses
- [ ] Handle errors gracefully (show in UI, don't crash)
- [ ] Run code generation

**Testing:**
- [ ] Test with no saved responses (new questionnaire)
- [ ] Test with some completed sections
- [ ] Test with all completed sections
- [ ] Test error handling (network failure)

**Completion Criteria:**
- ✅ Provider builds successfully
- ✅ Loads saved progress from server
- ✅ Handles errors without crashing

---

#### 3.2 Implement answerQuestion() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 1 hour

**Add to Provider Class:**
```dart
/// Update answer for a question
/// - If section is NEW: Save to in-memory state only
/// - If section is COMPLETED: Save to in-memory AND server immediately
Future<void> answerQuestion({
  required String sectionKey,
  required String questionKey,
  required dynamic value,
}) async {
  await state.whenData((current) async {
    // Check if editing a completed section
    final isEditingCompletedSection = current.completedSections.contains(sectionKey);

    // Update in-memory state
    final updatedResponses = {
      ...current.currentSectionResponses,
      questionKey: QuestionResponse(
        questionKey: questionKey,
        sectionKey: sectionKey,
        value: value,
        answeredAt: DateTime.now(),
      ),
    };

    state = AsyncData(current.copyWith(
      currentSectionResponses: updatedResponses,
      error: null,  // Clear previous errors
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
          currentSectionResponses: updatedResponses,
          error: 'Failed to save: ${e.toString()}',
        ));
        rethrow;  // Let UI handle error
      }
    }
  }).value;
}
```

**Checklist:**
- [ ] Implement method signature
- [ ] Check if section is in completedSections (edit mode detection)
- [ ] Update currentSectionResponses map
- [ ] Create new QuestionResponse with current timestamp
- [ ] If edit mode: call service.updateQuestionResponse()
- [ ] Handle errors with state update
- [ ] Clear previous errors on successful answer
- [ ] Rethrow errors for UI handling

**Testing:**
- [ ] Test answering in new section (no API call)
- [ ] Test answering in completed section (API call made)
- [ ] Test multiple answers in quick succession
- [ ] Test error handling (network failure)
- [ ] Verify in-memory state updates immediately

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Correctly detects edit mode
- ✅ Updates server only when needed
- ✅ Handles errors gracefully

---

#### 3.3 Implement completeSection() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**Add to Provider Class:**
```dart
/// Mark section as complete and save to server
/// Called when user answers last question in section
Future<void> completeSection(String sectionKey) async {
  await state.whenData((current) async {
    // Set loading state
    state = AsyncData(current.copyWith(isLoading: true, error: null));

    try {
      final service = ref.read(questionnaireResponseServiceProvider);

      // Filter responses for this section only
      final sectionResponses = Map.fromEntries(
        current.currentSectionResponses.entries.where(
          (e) => e.value.sectionKey == sectionKey
        )
      );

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
        currentSectionResponses: {},
        isLoading: false,
      ));
    } catch (e) {
      // Set error state but keep responses in memory
      state = AsyncData(current.copyWith(
        isLoading: false,
        error: 'Failed to save section: ${e.toString()}',
      ));
      rethrow;  // Let UI handle error
    }
  }).value;
}
```

**Checklist:**
- [ ] Implement method signature
- [ ] Set isLoading = true before operation
- [ ] Filter currentSectionResponses for target section
- [ ] Validate responses exist
- [ ] Call service.saveSection()
- [ ] On success: add to completedSections, clear currentSectionResponses
- [ ] Set isLoading = false after operation
- [ ] Handle errors with state update
- [ ] Rethrow for UI handling

**Testing:**
- [ ] Test successful section save
- [ ] Test with empty responses (should throw)
- [ ] Test with mixed section responses (should filter)
- [ ] Test network error handling
- [ ] Test validation error from server

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Successfully saves section to server
- ✅ Updates state correctly
- ✅ Handles all error scenarios

---

#### 3.4 Implement submitQuestionnaire() Method ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 30 minutes

**Add to Provider Class:**
```dart
/// Final submission of questionnaire
/// Validates all sections complete before submitting
Future<void> submitQuestionnaire() async {
  await state.whenData((current) async {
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
      rethrow;  // UI will show dialog with missing questions
    } catch (e) {
      state = AsyncData(current.copyWith(
        isLoading: false,
        error: 'Submission failed: ${e.toString()}',
      ));
      rethrow;
    }
  }).value;
}
```

**Checklist:**
- [ ] Implement method signature
- [ ] Set isLoading = true before operation
- [ ] Call service.submitQuestionnaire()
- [ ] Handle success (clear loading)
- [ ] Handle SubmissionIncompleteException specially
- [ ] Handle generic errors
- [ ] Rethrow for UI handling

**Testing:**
- [ ] Test successful submission
- [ ] Test incomplete submission (parse missing questions)
- [ ] Test expired questionnaire
- [ ] Test already submitted
- [ ] Test network error

**Completion Criteria:**
- ✅ Method implemented and compiles
- ✅ Successfully submits complete questionnaire
- ✅ Properly handles incomplete submission errors

---

#### 3.5 Add Helper Methods ⬜
**Status**: 🔴 Not Started
**Priority**: Low
**Estimated**: 15 minutes

**Add to Provider Class:**
```dart
/// Get response for a specific question
QuestionResponse? getResponse(String questionKey) {
  return state.valueOrNull?.currentSectionResponses[questionKey];
}

/// Check if section is completed (saved to server)
bool isSectionCompleted(String sectionKey) {
  return state.valueOrNull?.completedSections.contains(sectionKey) ?? false;
}

/// Get all responses for a specific section
Map<String, QuestionResponse> getSectionResponses(String sectionKey) {
  final allResponses = state.valueOrNull?.currentSectionResponses ?? {};
  return Map.fromEntries(
    allResponses.entries.where((e) => e.value.sectionKey == sectionKey)
  );
}

/// Clear error state
void clearError() {
  state.whenData((current) {
    state = AsyncData(current.copyWith(error: null));
  });
}
```

**Checklist:**
- [ ] Implement getResponse()
- [ ] Implement isSectionCompleted()
- [ ] Implement getSectionResponses()
- [ ] Implement clearError()
- [ ] Add documentation for each method

**Completion Criteria:**
- ✅ All helper methods implemented
- ✅ Methods are safe (handle null states)

---

### Phase 3 Completion Checklist

- [ ] All 5 tasks completed
- [ ] Provider fully functional
- [ ] All methods tested manually
- [ ] State updates correctly in all scenarios
- [ ] Errors handled gracefully

**Sign-off**: _______________ Date: ___________

---

## Phase 4: UI Integration

**Status**: 🔴 Not Started
**Duration**: 3-4 hours
**Completion**: 0/5 tasks

### Objectives
- Update QuestionnaireScreen to use new provider
- Implement edit mode handling
- Update ReviewScreen with submission
- Add loading and error UI feedback
- Test complete user flows

### Tasks

#### 4.1 Update QuestionnaireScreen - Answer Handling ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 1 hour

**File**: `lib/features/questionnaire/presentation/screens/questionnaire_screen.dart`

**Update `_handleSubmitAnswer()` Method:**
```dart
void _handleSubmitAnswer(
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
```

**Checklist:**
- [ ] Update method to be async
- [ ] Call provider.answerQuestion() with await
- [ ] Add edit mode detection
- [ ] Handle edit mode: show success, navigate to review
- [ ] Handle normal mode: complete section if last question
- [ ] Add try-catch for error handling
- [ ] Show appropriate SnackBars for success/error
- [ ] Update button text based on mode ("Update" vs "Next")

**Testing:**
- [ ] Test answering in new section
- [ ] Test answering last question (section save)
- [ ] Test editing in completed section
- [ ] Test error scenarios (network failure)
- [ ] Verify navigation flows

**Completion Criteria:**
- ✅ Answers saved correctly
- ✅ Edit mode detected and handled
- ✅ User feedback clear and helpful

---

#### 4.2 Update QuestionnaireScreen - Loading States ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 30 minutes

**Add Loading Indicator:**
```dart
// Add to build() method, watch loading state
final responseState = ref.watch(
  questionnaireResponseProvider(
    channelId: widget.channelId,
    assignmentId: widget.assignmentId,
  )
).value;

final isLoading = responseState?.isLoading ?? false;

// Update submit button to show loading
FilledButton(
  onPressed: isLoading ? null : () => _handleSubmitAnswer(...),
  child: isLoading
      ? const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
      : Text(submitButtonText),
)
```

**Checklist:**
- [ ] Watch provider loading state
- [ ] Disable submit button during loading
- [ ] Show spinner in button during loading
- [ ] Prevent navigation during loading
- [ ] Test loading states in various scenarios

**Completion Criteria:**
- ✅ Loading states visible to user
- ✅ Cannot double-submit while loading

---

#### 4.3 Update ReviewScreen - Add Submission ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 1 hour

**File**: `lib/features/questionnaire/presentation/screens/questionnaire_review_screen.dart`

**Update `_handleContinue()` Method:**
```dart
void _handleContinue(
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
    // Continue to next section (existing logic)
    // ...
  }
}

// Add new helper method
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
            // Navigate to first missing question
            final firstMissing = missingQuestions.first;
            // TODO: Navigate to question
          },
          child: const Text('Fix Now'),
        ),
      ],
    ),
  );
}
```

**Checklist:**
- [ ] Add confirmation dialog before submission
- [ ] Call provider.submitQuestionnaire()
- [ ] Handle success (show message, navigate away)
- [ ] Handle SubmissionIncompleteException (show dialog)
- [ ] Implement _showIncompleteDialog()
- [ ] Add navigation to first missing question (optional)
- [ ] Update button text to "Submit Questionnaire" when all complete
- [ ] Show loading state during submission

**Testing:**
- [ ] Test successful submission
- [ ] Test incomplete submission (dialog appears)
- [ ] Test error handling (network failure)
- [ ] Test confirmation dialog (cancel works)
- [ ] Verify navigation after success

**Completion Criteria:**
- ✅ Submission works end-to-end
- ✅ User cannot submit incomplete questionnaire
- ✅ Clear error messages and recovery flows

---

#### 4.4 Add Error Display Widget ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 30 minutes

**File**: `lib/features/questionnaire/presentation/widgets/error_banner.dart` (NEW)

**Create Error Banner Widget:**
```dart
import 'package:flutter/material.dart';

class ErrorBanner extends StatelessWidget {
  final String? errorMessage;
  final VoidCallback? onRetry;
  final VoidCallback? onDismiss;

  const ErrorBanner({
    super.key,
    this.errorMessage,
    this.onRetry,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    if (errorMessage == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              errorMessage!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onErrorContainer,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          if (onDismiss != null)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: onDismiss,
              iconSize: 20,
            ),
        ],
      ),
    );
  }
}
```

**Use in QuestionnaireScreen:**
```dart
// Add to build() above main content
ErrorBanner(
  errorMessage: responseState?.error,
  onDismiss: () {
    ref.read(
      questionnaireResponseProvider(...).notifier
    ).clearError();
  },
)
```

**Checklist:**
- [ ] Create ErrorBanner widget
- [ ] Add to QuestionnaireScreen
- [ ] Add to ReviewScreen
- [ ] Test error display
- [ ] Test dismiss functionality

**Completion Criteria:**
- ✅ Error banner appears on errors
- ✅ Can be dismissed
- ✅ Retry button works (if provided)

---

#### 4.5 Update Navigation for Edit Mode ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 30 minutes

**Update Button Text Logic:**
```dart
// In QuestionnaireScreen
String _getSubmitButtonText(
  QuestionnaireResponseState? responseState,
  Section currentSection,
  bool isLastQuestion,
) {
  final isEditMode = responseState?.completedSections.contains(
    currentSection.sectionKey
  ) ?? false;

  if (isEditMode) {
    return 'Update';
  } else if (isLastQuestion) {
    return 'Complete Section';
  } else {
    return 'Next';
  }
}
```

**Checklist:**
- [ ] Extract button text logic to helper method
- [ ] Use in QuestionInputCard
- [ ] Test button text changes correctly
- [ ] Update navigation behavior based on mode

**Completion Criteria:**
- ✅ Button text reflects current mode
- ✅ Navigation behaves correctly in edit mode

---

### Phase 4 Completion Checklist

- [ ] All 5 tasks completed
- [ ] QuestionnaireScreen fully integrated
- [ ] ReviewScreen has submission
- [ ] Loading states implemented
- [ ] Error handling comprehensive
- [ ] User flows tested end-to-end

**Sign-off**: _______________ Date: ___________

---

## Phase 5: Testing & Polish

**Status**: 🔴 Not Started
**Duration**: 1-2 hours
**Completion**: 0/4 tasks

### Objectives
- Write comprehensive unit tests
- Perform integration testing
- Fix bugs and edge cases
- Polish UX and messaging

### Tasks

#### 5.1 Write Service Layer Unit Tests ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**File**: `test/features/questionnaire/data/services/questionnaire_response_service_test.dart` (NEW)

**Test Coverage:**
```dart
group('QuestionnaireResponseService', () {
  late QuestionnaireResponseService service;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    service = QuestionnaireResponseService(dioClient: mockDioClient);
  });

  group('loadResponses', () {
    test('returns empty map for new questionnaire', () async {
      // Mock 404 for all sections
      // Verify returns {}
    });

    test('returns saved sections', () async {
      // Mock 200 for some sections
      // Verify returns correct map
    });

    test('handles authentication errors', () async {
      // Mock 401 response
      // Verify throws AuthException
    });
  });

  group('saveSection', () {
    test('saves section successfully', () async {
      // Mock successful save
      // Verify API called with correct data
    });

    test('throws on validation error', () async {
      // Mock 400 response
      // Verify throws ResponseValidationException
    });

    test('throws on expired questionnaire', () async {
      // Mock 410 response
      // Verify throws QuestionnaireExpiredException
    });
  });

  group('updateQuestionResponse', () {
    test('updates question successfully', () async {
      // Test implementation
    });

    test('handles not found error', () async {
      // Test implementation
    });
  });

  group('submitQuestionnaire', () {
    test('submits successfully', () async {
      // Test implementation
    });

    test('parses incomplete submission error', () async {
      // Mock 400 with missing questions
      // Verify throws SubmissionIncompleteException with details
    });
  });
});
```

**Checklist:**
- [ ] Create test file
- [ ] Set up mocks for DioClient
- [ ] Write tests for loadResponses (3 tests)
- [ ] Write tests for saveSection (3 tests)
- [ ] Write tests for updateQuestionResponse (2 tests)
- [ ] Write tests for submitQuestionnaire (3 tests)
- [ ] Achieve >80% code coverage on service
- [ ] All tests pass

**Completion Criteria:**
- ✅ Minimum 11 tests written
- ✅ All tests passing
- ✅ Edge cases covered

---

#### 5.2 Write Provider Unit Tests ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 45 minutes

**File**: `test/features/questionnaire/presentation/providers/questionnaire_response_provider_test.dart`

**Test Coverage:**
```dart
group('QuestionnaireResponseProvider', () {
  late ProviderContainer container;
  late MockQuestionnaireResponseService mockService;

  setUp(() {
    mockService = MockQuestionnaireResponseService();
    container = ProviderContainer(
      overrides: [
        questionnaireResponseServiceProvider.overrideWithValue(mockService),
      ],
    );
  });

  test('build loads responses from server', () async {
    // Mock service.loadResponses()
    // Verify state initialized correctly
  });

  test('answerQuestion updates in-memory for new section', () async {
    // Answer question in non-completed section
    // Verify currentSectionResponses updated
    // Verify NO service call made
  });

  test('answerQuestion calls API for completed section', () async {
    // Set section as completed
    // Answer question
    // Verify service.updateQuestionResponse called
  });

  test('completeSection saves to server', () async {
    // Add responses to currentSectionResponses
    // Call completeSection
    // Verify service.saveSection called
    // Verify state updated (completedSections, currentSectionResponses cleared)
  });

  test('completeSection handles errors', () async {
    // Mock service throws error
    // Verify error set in state
    // Verify isLoading = false
  });

  test('submitQuestionnaire calls service', () async {
    // Call submitQuestionnaire
    // Verify service.submitQuestionnaire called
  });

  test('helper methods work correctly', () async {
    // Test getResponse
    // Test isSectionCompleted
    // Test getSectionResponses
  });
});
```

**Checklist:**
- [ ] Create test file
- [ ] Set up provider test container
- [ ] Mock service layer
- [ ] Write build() test
- [ ] Write answerQuestion() tests (2 tests)
- [ ] Write completeSection() tests (2 tests)
- [ ] Write submitQuestionnaire() test
- [ ] Write helper method tests
- [ ] All tests pass

**Completion Criteria:**
- ✅ Minimum 8 tests written
- ✅ All tests passing
- ✅ State management logic verified

---

#### 5.3 Integration Testing ⬜
**Status**: 🔴 Not Started
**Priority**: Medium
**Estimated**: 30 minutes

**File**: `integration_test/questionnaire_response_flow_test.dart`

**Test Scenarios:**
```dart
testWidgets('Complete section flow', (tester) async {
  // 1. Navigate to questionnaire
  // 2. Answer 3 questions
  // 3. Click "Complete Section"
  // 4. Verify navigation to review
  // 5. Verify section marked as completed
});

testWidgets('Edit answer flow', (tester) async {
  // 1. Start with completed section
  // 2. Click edit on question
  // 3. Change answer
  // 4. Click "Update"
  // 5. Verify review screen shows new answer
});

testWidgets('Submit questionnaire flow', (tester) async {
  // 1. Complete all sections
  // 2. Navigate to review
  // 3. Click "Submit Questionnaire"
  // 4. Confirm dialog
  // 5. Verify success message
});
```

**Checklist:**
- [ ] Set up integration test environment
- [ ] Write complete section test
- [ ] Write edit answer test
- [ ] Write submit questionnaire test
- [ ] Test with mock backend
- [ ] All integration tests pass

**Completion Criteria:**
- ✅ 3 integration tests written and passing
- ✅ Full user flows validated

---

#### 5.4 Manual Testing & Bug Fixes ⬜
**Status**: 🔴 Not Started
**Priority**: High
**Estimated**: 1 hour

**Manual Test Checklist:**

**Happy Path:**
- [ ] Complete questionnaire from start to finish
- [ ] Edit answer in completed section
- [ ] Resume incomplete questionnaire
- [ ] Submit complete questionnaire

**Error Scenarios:**
- [ ] Network failure during section save
- [ ] Network failure during submission
- [ ] Submit incomplete questionnaire
- [ ] Expired questionnaire
- [ ] Invalid answer values

**Edge Cases:**
- [ ] Multiple rapid answer changes
- [ ] Back button during save
- [ ] App backgrounded during save
- [ ] Very long text answers
- [ ] Special characters in answers

**UX Polish:**
- [ ] Loading states feel responsive
- [ ] Error messages are clear and helpful
- [ ] Navigation flows make sense
- [ ] Button states correct (enabled/disabled)
- [ ] No visual glitches

**Bug Tracking:**
Create issues for any bugs found:
- Bug #1: _______________
- Bug #2: _______________
- Bug #3: _______________

**Completion Criteria:**
- ✅ All happy path scenarios work
- ✅ All error scenarios handled gracefully
- ✅ No critical bugs remaining
- ✅ UX feels polished

---

### Phase 5 Completion Checklist

- [ ] All 4 tasks completed
- [ ] Unit tests written and passing
- [ ] Integration tests passing
- [ ] Manual testing completed
- [ ] No critical bugs
- [ ] Code ready for production

**Sign-off**: _______________ Date: ___________

---

## Final Checklist

### Code Quality
- [ ] All code compiles without errors
- [ ] No linter warnings
- [ ] Code follows project style guide
- [ ] Proper error handling throughout
- [ ] Logging added for debugging

### Documentation
- [ ] All public methods documented
- [ ] README updated (if needed)
- [ ] API endpoint behavior documented
- [ ] Known issues documented

### Testing
- [ ] Unit tests pass (>80% coverage)
- [ ] Integration tests pass
- [ ] Manual testing completed
- [ ] Edge cases verified

### Performance
- [ ] No unnecessary API calls
- [ ] State updates optimized
- [ ] No memory leaks
- [ ] Response times acceptable

### Security
- [ ] No sensitive data logged
- [ ] JWT auth working correctly
- [ ] Input validation in place
- [ ] Error messages don't leak info

---

## Known Issues & Future Work

### Known Issues
- [ ] Issue #1: _______________
- [ ] Issue #2: _______________

### Future Enhancements (Not in Scope)
- [ ] Auto-save with debouncing
- [ ] Offline support with local DB
- [ ] Progress analytics
- [ ] Advanced validation rules
- [ ] Response versioning

---

## Sign-Off

**Developer**: _______________ Date: ___________
**Code Reviewer**: _______________ Date: ___________
**QA**: _______________ Date: ___________
**Product Owner**: _______________ Date: ___________

---

## Version History

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | 2025-01-24 | Initial implementation plan | Claude (AI) |
| 1.1 | 2025-01-24 | Simplified to use OpenAPI DTOs directly, removed mapper tasks, reduced Phase 1 & 2 time estimates | Claude (AI) |

---

## Notes

Use this space for implementation notes, discoveries, and decisions made during development:

```
[Notes go here as you implement]
```
