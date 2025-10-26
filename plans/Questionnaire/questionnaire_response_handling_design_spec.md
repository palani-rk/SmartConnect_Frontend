# Questionnaire Response Handling - Design Specification

## Document Information
- **Version**: 1.1
- **Last Updated**: 2025-01-24
- **Status**: Draft
- **Author**: Claude (AI Assistant)
- **Change Log**: v1.1 - Simplified architecture to use OpenAPI DTOs directly (removed mapper layer)

---

## Table of Contents
1. [Overview](#overview)
2. [Architecture](#architecture)
3. [Data Models](#data-models)
4. [Service Layer](#service-layer)
5. [State Management](#state-management)
6. [User Flows](#user-flows)
7. [API Integration](#api-integration)
8. [Error Handling](#error-handling)
9. [Testing Strategy](#testing-strategy)

---

## Overview

### Purpose
This document specifies the design for questionnaire response handling in the SmartConnect Flutter application. The system enables users to answer questionnaires, save their progress, edit previous answers, and submit completed questionnaires to the backend server.

### Scope
- **In Scope:**
  - Answer capture and storage (in-memory during section completion)
  - Section-based bulk saves to server
  - Individual question updates for editing scenarios
  - Response loading from server (resume functionality)
  - Final questionnaire submission
  - Error handling and user feedback

- **Out of Scope:**
  - Real-time auto-save (debounced saves)
  - Offline persistence (local database)
  - Response analytics and reporting
  - Multi-user collaboration
  - Response versioning/history

### Design Principles
1. **Simplicity First**: Section-based saves, no complex sync mechanisms
2. **Server as Source of Truth**: Load responses from server on init
3. **Optimistic UI**: Immediate in-memory updates, async server saves
4. **Clear User Feedback**: Loading states and error messages
5. **Direct DTO Usage**: Use OpenAPI-generated DTOs throughout (no mapper layer)
6. **Separation of Concerns**: Service → Provider → UI layers

---

## Architecture

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         UI Layer                                 │
│  ┌──────────────────┐  ┌──────────────────┐  ┌───────────────┐ │
│  │ Questionnaire    │  │ Review Screen    │  │ Welcome       │ │
│  │ Screen           │  │                  │  │ Screen        │ │
│  └──────────────────┘  └──────────────────┘  └───────────────┘ │
└────────────────────────────────┬────────────────────────────────┘
                                 │ Riverpod Providers
┌────────────────────────────────▼────────────────────────────────┐
│                    State Management Layer                        │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │ QuestionnaireResponseProvider                            │   │
│  │  - In-memory response state                              │   │
│  │  - Answer capture                                        │   │
│  │  - Section completion tracking                           │   │
│  └──────────────────────────────────────────────────────────┘   │
└────────────────────────────────┬────────────────────────────────┘
                                 │ Service Calls
┌────────────────────────────────▼────────────────────────────────┐
│                      Service Layer                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │ QuestionnaireResponseService                             │   │
│  │  - Business logic and validation                         │   │
│  │  - API client orchestration                              │   │
│  │  - Direct DTO pass-through (no mapping)                  │   │
│  └──────────────────────────────────────────────────────────┘   │
└────────────────────────────────┬────────────────────────────────┘
                                 │ HTTP Requests
┌────────────────────────────────▼────────────────────────────────┐
│                    OpenAPI Generated Clients                     │
│  ┌───────────────────┐  ┌────────────────┐  ┌────────────────┐ │
│  │ Individual        │  │ Section Based  │  │ Submissions    │ │
│  │ Questions API     │  │ API            │  │ API            │ │
│  └───────────────────┘  └────────────────┘  └────────────────┘ │
└────────────────────────────────┬────────────────────────────────┘
                                 │ JWT Auth + DioClient
┌────────────────────────────────▼────────────────────────────────┐
│                      Backend REST API                            │
└──────────────────────────────────────────────────────────────────┘
```

### Component Responsibilities

| Component | Responsibility |
|-----------|---------------|
| **UI Screens** | User interaction, input validation, navigation |
| **Providers** | State management, business logic coordination, DTO handling |
| **Service Layer** | API orchestration, business validation, error handling |
| **OpenAPI Clients** | HTTP communication, DTO serialization/deserialization |
| **DioClient** | JWT authentication, error interceptors |

---

## Data Models

### State Model (Freezed)

#### QuestionnaireResponseState
```dart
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
```

**Fields:**
- `assignmentId`: UUID of the questionnaire assignment
- `channelId`: UUID of the channel context
- `currentSectionResponses`: List of QuestionResponseDto (OpenAPI DTO - in-memory only)
- `completedSections`: Set of sectionKeys that have been saved to server
- `isLoading`: Indicates active server communication
- `error`: Error message if last operation failed

**Note:** We use `BuiltList<QuestionResponseDto>` directly instead of a custom domain model to avoid unnecessary mapping.

### OpenAPI DTOs (Built Value - Auto-Generated)

**All response data uses OpenAPI-generated DTOs directly. No custom domain models needed.**

#### QuestionResponseDto (Read from server)
```dart
@BuiltValue()
abstract class QuestionResponseDto {
  String get id;              // Server UUID
  String get questionKey;     // Business key
  String get sectionKey;      // Section business key
  JsonObject get responseValue;  // The actual answer (supports any JSON type)
  DateTime get answeredAt;    // When answered
  DateTime get updatedAt;     // Last updated
  JsonObject? get responseMetadata;  // Server metadata (optional)
}
```

#### QuestionResponseInputDto (Send to server)
```dart
@BuiltValue()
abstract class QuestionResponseInputDto {
  String get questionKey;
  JsonObject get value;  // The answer value
}
```

#### SaveSectionResponseDto (Request body)
```dart
@BuiltValue()
abstract class SaveSectionResponseDto {
  BuiltList<QuestionResponseInputDto> get responses;
}
```

#### SectionResponseDto (Read from server)
```dart
@BuiltValue()
abstract class SectionResponseDto {
  String get id;                                    // Server UUID
  String get submissionId;                          // Submission reference
  String get sectionKey;                            // Business key
  SectionResponseDtoStatusEnum get status;          // not_started|in_progress|completed
  DateTime get lastSavedAt;                         // Last save timestamp
  SectionProgressDto get progress;                  // Progress stats
  DateTime? get startedAt;                          // When first answered
  DateTime? get completedAt;                        // When completed
  BuiltList<QuestionResponseInputDto>? get questionResponses;  // All responses
}
```

#### SubmissionResponseDto (Final submission)
```dart
@BuiltValue()
abstract class SubmissionResponseDto {
  String get submissionId;
  String get status;  // 'submitted', 'incomplete'
  DateTime get submittedAt;
  ProgressDataDto get progress;
}
```

#### IncompleteSubmissionErrorDto (Error response)
```dart
@BuiltValue()
abstract class IncompleteSubmissionErrorDto {
  String get error;
  String get message;
  BuiltList<MissingRequiredQuestionDto> get missingQuestions;
}
```

---

## Service Layer

### QuestionnaireResponseService

**File**: `lib/features/questionnaire/data/services/questionnaire_response_service.dart`

#### Constructor
```dart
class QuestionnaireResponseService {
  final QuestionnaireResponsesIndividualQuestionsApi _individualApi;
  final QuestionnaireResponsesSectionBasedApi _sectionApi;
  final QuestionnaireResponsesSubmissionsApi _submissionApi;
  final Serializers _serializers;

  QuestionnaireResponseService({required DioClient dioClient})
      : _individualApi = QuestionnaireResponsesIndividualQuestionsApi(
          dioClient.dio,
          standardSerializers
        ),
        _sectionApi = QuestionnaireResponsesSectionBasedApi(
          dioClient.dio,
          standardSerializers
        ),
        _submissionApi = QuestionnaireResponsesSubmissionsApi(
          dioClient.dio,
          standardSerializers
        ),
        _serializers = standardSerializers;
}
```

#### Core Methods

##### 1. Load Responses
```dart
/// Load existing response data for all sections
/// Returns OpenAPI DTOs directly - no transformation
Future<Map<String, SectionResponseDto>> loadResponses({
  required String channelId,
  required String assignmentId,
  required List<String> sectionKeys,
}) async
```

**Behavior:**
- Iterates through all section keys
- Calls `GET /api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/status`
- Returns DTOs directly (no transformation needed)
- Returns map of sectionKey → SectionResponseDto
- Silently skips sections with no saved data (404 responses)

**Error Handling:**
- 404: Expected for unanswered sections, continue
- 401/403: Throw AuthException (handled by DioClient)
- 500: Throw ServerException

##### 2. Save Section
```dart
/// Save all responses for a completed section
/// Accepts OpenAPI DTOs directly
Future<void> saveSection({
  required String channelId,
  required String assignmentId,
  required String sectionKey,
  required BuiltList<QuestionResponseDto> questionResponses,
}) async
```

**Behavior:**
- Converts QuestionResponseDto to QuestionResponseInputDto (simple field extraction)
- Calls `POST /api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses`
- Validates response success
- No return value (throws on error)

**Validation:**
- Check questionResponses is not empty
- Validate each value matches question type (done by backend)

**DTO Conversion:**
```dart
// Convert QuestionResponseDto → QuestionResponseInputDto
final inputDtos = questionResponses.map((dto) =>
  QuestionResponseInputDto((b) => b
    ..questionKey = dto.questionKey
    ..value = dto.responseValue  // Direct passthrough
  )
).toBuiltList();
```

##### 3. Update Question Response
```dart
/// Update individual question response
/// Used when editing a previously completed section
Future<void> updateQuestionResponse({
  required String channelId,
  required String assignmentId,
  required String sectionKey,
  required String questionKey,
  required dynamic value,
}) async
```

**Behavior:**
- Transforms value to JsonObject
- Calls `POST /api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey}`
- Used ONLY for editing completed sections
- Immediate server update (no batching)

**Note:** OpenAPI spec may need verification - endpoint signature unclear on body parameter

##### 4. Submit Questionnaire
```dart
/// Final submission of completed questionnaire
/// Validates all sections are complete server-side
Future<SubmissionResponseDto> submitQuestionnaire({
  required String channelId,
  required String assignmentId,
}) async
```

**Behavior:**
- Calls `POST /api/channels/{channelId}/questionnaires/{assignmentId}/submit`
- Backend validates all required questions answered
- Returns submission confirmation with timestamp
- Marks assignment as complete

**Error Handling:**
- 400: Incomplete submission (missing required questions)
- Returns `IncompleteSubmissionErrorDto` with details

---

## State Management

### QuestionnaireResponseProvider

**File**: `lib/features/questionnaire/presentation/providers/questionnaire_response_provider.dart`

#### Provider Definition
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
    );
  }
}
```

#### State Mutation Methods

##### 1. Answer Question
```dart
/// Update answer for a question
/// - If section is NEW: Save to in-memory state only
/// - If section is COMPLETED: Save to in-memory AND server immediately
Future<void> answerQuestion({
  required String sectionKey,
  required String questionKey,
  required dynamic value,
}) async
```

**Logic Flow:**
```
1. Check if sectionKey is in completedSections
2. Update currentSectionResponses in-memory
3. IF section is completed:
   - Call service.updateQuestionResponse()
   - Handle errors (show to user)
4. ELSE:
   - No server call (wait for completeSection)
```

##### 2. Complete Section
```dart
/// Mark section as complete and save to server
/// Called when user answers last question in section
Future<void> completeSection(String sectionKey) async
```

**Logic Flow:**
```
1. Set isLoading = true
2. Filter currentSectionResponses for this section only
3. Call service.saveSection()
4. On success:
   - Add sectionKey to completedSections
   - Clear currentSectionResponses
   - Set isLoading = false
5. On error:
   - Set error message
   - Set isLoading = false
   - Rethrow (UI will handle)
```

##### 3. Submit Questionnaire
```dart
/// Final submission of questionnaire
/// Validates all sections complete before submitting
Future<void> submitQuestionnaire() async
```

**Logic Flow:**
```
1. Set isLoading = true
2. Call service.submitQuestionnaire()
3. On success:
   - Set isLoading = false
   - Return success
4. On error:
   - Set error message
   - Set isLoading = false
   - Rethrow (UI will show error dialog)
```

#### Helper Methods
```dart
/// Get response for a specific question
QuestionResponse? getResponse(String questionKey)

/// Check if section is completed (saved to server)
bool isSectionCompleted(String sectionKey)
```

---

## User Flows

### Flow 1: First-Time Section Completion

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. User navigates to QuestionnaireScreen                        │
│    - Provider loads: currentSectionResponses = {}               │
│    - completedSections = {} (first time)                        │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 2. User answers Question 1                                      │
│    - Call: answerQuestion(sectionKey: 'demographics',           │
│              questionKey: 'age', value: 25)                     │
│    - State: currentSectionResponses['age'] = {value: 25}        │
│    - Server: NO CALL (not completed section)                    │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 3. User answers Question 2                                      │
│    - State: currentSectionResponses['gender'] = {value: 'M'}    │
│    - Server: NO CALL                                            │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 4. User answers Question 3 (LAST in section)                    │
│    - State: currentSectionResponses['location'] = {...}         │
│    - Server: NO CALL                                            │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 5. User clicks "Complete Section"                               │
│    - Call: completeSection('demographics')                      │
│    - Server: POST /sections/demographics/responses              │
│      Body: {responses: [age, gender, location]}                 │
│    - State: completedSections.add('demographics')               │
│    - State: currentSectionResponses = {} (cleared)              │
│    - Navigate: Review Screen                                    │
└─────────────────────────────────────────────────────────────────┘
```

### Flow 2: Editing Previously Completed Section

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. User on Review Screen                                        │
│    - Sees: Section "Demographics" with 3 Q&A pairs              │
│    - State: completedSections = {'demographics'}                │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 2. User clicks "Edit" on Question 2 (gender)                    │
│    - Navigate: QuestionnaireScreen(sectionIndex: 0, qIndex: 1) │
│    - Load existing answer: currentValue = 'M'                   │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 3. User updates answer to 'F'                                   │
│    - Call: answerQuestion(sectionKey: 'demographics',           │
│              questionKey: 'gender', value: 'F')                 │
│    - Check: 'demographics' in completedSections? YES            │
│    - State: currentSectionResponses['gender'] = {value: 'F'}    │
│    - Server: POST /questions/demographics/gender (IMMEDIATE)    │
│      Body: {value: 'F'}                                         │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 4. User clicks "Update"                                         │
│    - Show: "Answer updated successfully" (SnackBar)             │
│    - Navigate: Review Screen                                    │
│    - UI shows: Updated answer 'F'                               │
└─────────────────────────────────────────────────────────────────┘
```

### Flow 3: Resuming Incomplete Questionnaire

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. User returns to questionnaire (different session)            │
│    - Provider build() called                                    │
│    - Server: GET /sections/demographics/status → 200 OK         │
│    - Server: GET /sections/medical/status → 404 Not Found       │
│    - State: completedSections = {'demographics'}                │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 2. Review Screen shows                                          │
│    - Completed: Demographics (with all answers from server)     │
│    - Upcoming: Medical History (0 of 5 answered)                │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 3. User clicks "Continue to Medical History"                    │
│    - Navigate: QuestionnaireScreen(sectionIndex: 1, qIndex: 0) │
│    - Start fresh: currentSectionResponses = {}                  │
└─────────────────────────────────────────────────────────────────┘
```

### Flow 4: Final Submission

```
┌─────────────────────────────────────────────────────────────────┐
│ 1. User completes last section                                  │
│    - State: completedSections = {'demo', 'medical', 'consent'}  │
│    - Navigate: Review Screen                                    │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 2. Review Screen shows                                          │
│    - All sections completed ✓                                   │
│    - Button: "Submit Questionnaire" (enabled)                   │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 3. User clicks "Submit Questionnaire"                           │
│    - Call: submitQuestionnaire()                                │
│    - Server: POST /submit                                       │
│    - Backend validates: All required questions answered         │
│    - Response: {submissionId, status: 'submitted', ...}         │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────┐
│ 4. Success                                                      │
│    - Show: "Questionnaire submitted successfully!" (SnackBar)   │
│    - Navigate: Welcome Screen (or Channel List)                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## API Integration

### Endpoint Mapping

| Operation | HTTP Method | Endpoint | Use Case |
|-----------|------------|----------|----------|
| **Load Section Status** | GET | `/api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/status` | Resume questionnaire |
| **Save Section** | POST | `/api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses` | Complete section |
| **Update Question** | POST | `/api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey}` | Edit answer |
| **Submit** | POST | `/api/channels/{channelId}/questionnaires/{assignmentId}/submit` | Final submission |

### Request/Response Examples

#### Save Section Request
```json
POST /api/channels/uuid-123/questionnaires/uuid-456/sections/demographics/responses

{
  "responses": [
    {
      "questionKey": "age",
      "value": 25
    },
    {
      "questionKey": "gender",
      "value": "M"
    },
    {
      "questionKey": "location",
      "value": ["New York", "NY"]
    }
  ]
}
```

#### Save Section Response
```json
{
  "sectionKey": "demographics",
  "savedCount": 3,
  "progress": {
    "completedSections": 1,
    "totalSections": 3,
    "completedQuestions": 3,
    "totalQuestions": 15
  }
}
```

#### Submit Response (Success)
```json
{
  "submissionId": "uuid-789",
  "status": "submitted",
  "submittedAt": "2025-01-24T10:30:00Z",
  "progress": {
    "completedSections": 3,
    "totalSections": 3,
    "completedQuestions": 15,
    "totalQuestions": 15
  }
}
```

#### Submit Response (Incomplete)
```json
HTTP 400 Bad Request

{
  "error": "incomplete_submission",
  "message": "Cannot submit: 2 required questions unanswered",
  "missingQuestions": [
    {
      "sectionKey": "medical",
      "questionKey": "allergies",
      "questionText": "Do you have any allergies?"
    },
    {
      "sectionKey": "consent",
      "questionKey": "agreement",
      "questionText": "I agree to the terms"
    }
  ]
}
```

---

## Error Handling

### Error Categories

#### 1. Network Errors
**Scenarios:**
- No internet connection
- Server timeout
- Server unreachable

**Handling:**
```dart
try {
  await service.saveSection(...);
} on DioException catch (e) {
  if (e.type == DioExceptionType.connectionTimeout) {
    throw NetworkException('Connection timeout - please check your internet');
  } else if (e.type == DioExceptionType.unknown) {
    throw NetworkException('No internet connection');
  }
  rethrow;
}
```

**User Feedback:**
- SnackBar: "Network error. Please check your connection and try again."
- Retry button for critical operations (submission)

#### 2. Authentication Errors
**Scenarios:**
- Expired JWT token
- Invalid credentials
- Missing permissions

**Handling:**
- DioClient automatically handles 401 with token refresh
- If refresh fails → AuthException thrown
- UI catches and navigates to login

#### 3. Validation Errors
**Scenarios:**
- Required question not answered
- Invalid value format (e.g., email validation)
- Value out of range

**Handling:**
```dart
// Client-side validation (before API call)
if (question.required && value == null) {
  throw ValidationException('This question is required');
}

// Server-side validation (API response)
if (response.statusCode == 400) {
  final error = parseValidationError(response.data);
  throw ValidationException(error.message);
}
```

**User Feedback:**
- Inline error messages below input fields
- Red border on invalid inputs
- Clear instructions on how to fix

#### 4. Submission Errors
**Scenarios:**
- Incomplete questionnaire
- Assignment expired
- Already submitted

**Handling:**
```dart
try {
  await service.submitQuestionnaire(...);
} on ServerException catch (e) {
  if (e.statusCode == 400) {
    final incomplete = IncompleteSubmissionErrorDto.fromJson(e.data);
    throw SubmissionException(
      'Cannot submit: ${incomplete.missingQuestions.length} required questions unanswered',
      missingQuestions: incomplete.missingQuestions,
    );
  } else if (e.statusCode == 410) {
    throw QuestionnaireExpiredException('This questionnaire has expired');
  }
}
```

**User Feedback:**
- Dialog showing missing questions with navigation links
- Expired: Friendly message with contact support option

### Error Recovery Strategies

| Error Type | Recovery Strategy |
|------------|-------------------|
| **Network Timeout** | Retry with exponential backoff (max 3 attempts) |
| **Server 500** | Show error, log to analytics, allow retry |
| **Validation** | Highlight issue, guide user to fix |
| **Expired Token** | Auto-refresh, retry operation transparently |
| **Submission Incomplete** | Show dialog with missing questions, navigate to first missing |

---

## Testing Strategy

### Unit Tests

#### Service Layer Tests
**File**: `test/features/questionnaire/data/services/questionnaire_response_service_test.dart`

```dart
group('QuestionnaireResponseService', () {
  test('loadResponses returns empty map for new questionnaire', () async {
    // Given: Mock API returns 404 for all sections
    // When: loadResponses called
    // Then: Returns {} (empty map)
  });

  test('loadResponses returns saved sections', () async {
    // Given: Mock API returns 200 for section 'demographics'
    // When: loadResponses called
    // Then: Returns {'demographics': SectionResponse(...)}
  });

  test('saveSection transforms domain models to DTOs correctly', () async {
    // Given: Domain models with various value types
    // When: saveSection called
    // Then: DTO has correct structure, API called with right body
  });

  test('updateQuestionResponse handles edit correctly', () async {
    // Given: Existing question with value 'A'
    // When: updateQuestionResponse called with 'B'
    // Then: API called with new value
  });

  test('submitQuestionnaire throws on incomplete submission', () async {
    // Given: Mock API returns 400 with missing questions
    // When: submitQuestionnaire called
    // Then: Throws SubmissionException with details
  });
});
```

#### Provider Tests
**File**: `test/features/questionnaire/presentation/providers/questionnaire_response_provider_test.dart`

```dart
group('QuestionnaireResponseProvider', () {
  test('answerQuestion updates in-memory state for new section', () {
    // Given: New section (not in completedSections)
    // When: answerQuestion called
    // Then: currentSectionResponses updated, NO API call
  });

  test('answerQuestion calls API for completed section', () async {
    // Given: Section in completedSections
    // When: answerQuestion called
    // Then: API called immediately with updated value
  });

  test('completeSection saves to server and updates state', () async {
    // Given: currentSectionResponses has 3 answers
    // When: completeSection called
    // Then: API called, completedSections updated, currentSectionResponses cleared
  });

  test('completeSection sets error on failure', () async {
    // Given: Mock service throws ServerException
    // When: completeSection called
    // Then: State has error message, isLoading = false
  });
});
```

### Integration Tests

#### Full Flow Tests
**File**: `integration_test/questionnaire_response_flow_test.dart`

```dart
testWidgets('Complete section saves to server', (tester) async {
  // 1. Navigate to questionnaire
  // 2. Answer all questions in section
  // 3. Click "Complete Section"
  // 4. Verify API call made with correct data
  // 5. Verify navigation to Review screen
  // 6. Verify section marked as completed
});

testWidgets('Edit answer updates server immediately', (tester) async {
  // 1. Start with completed section
  // 2. Navigate to edit mode
  // 3. Change answer
  // 4. Click "Update"
  // 5. Verify API call made immediately
  // 6. Verify Review screen shows updated answer
});

testWidgets('Resume questionnaire loads saved progress', (tester) async {
  // 1. Mock server returns 2 completed sections
  // 2. Open questionnaire
  // 3. Verify Review screen shows completed sections
  // 4. Verify can navigate to incomplete section
});
```

### Manual Testing Checklist

- [ ] Complete section for first time → Saves correctly
- [ ] Edit answer in completed section → Updates server immediately
- [ ] Close app mid-section → Answers lost (expected)
- [ ] Complete all sections → Submit button enabled
- [ ] Submit with missing required questions → Error dialog shown
- [ ] Network error during save → Error message shown with retry
- [ ] Expired token during operation → Auto-refreshes transparently
- [ ] Multiple edits in quick succession → Last value wins

---

## Appendix

### Glossary

| Term | Definition |
|------|------------|
| **Assignment** | Instance of a questionnaire template assigned to a channel |
| **Section** | Group of related questions within a questionnaire |
| **Question Key** | Unique identifier for a question (business key) |
| **Section Key** | Unique identifier for a section (business key) |
| **DTO** | Data Transfer Object - API request/response format |
| **Domain Model** | Application-level data structure (Freezed models) |
| **Completed Section** | Section where all responses have been saved to server |

### Future Enhancements

1. **Auto-Save** (v2.0)
   - Debounced saves every 30 seconds
   - Sync status indicator (saved/saving/error)
   - Conflict resolution for concurrent edits

2. **Offline Support** (v2.0)
   - Local database (Hive) for response persistence
   - Sync queue for failed operations
   - Resume editing without network

3. **Progress Analytics** (v3.0)
   - Time spent per question/section
   - Completion funnel tracking
   - Drop-off analysis

4. **Validation Engine** (v2.0)
   - Complex validation rules (conditional, cross-question)
   - Client-side validation to match server rules
   - Real-time validation feedback

---

## Version History

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | 2025-01-24 | Initial design specification | Claude (AI) |
| 1.1 | 2025-01-24 | Simplified to use OpenAPI DTOs directly, removed mapper layer | Claude (AI) |

