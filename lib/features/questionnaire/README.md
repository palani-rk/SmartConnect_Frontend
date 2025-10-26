# Questionnaire Feature

## Implementation Status: Phase 3 Complete ✅

Phase 1 (Data Models), Phase 2 (API Layer), and Phase 3 (Service Layer) of the Questionnaire feature have been successfully implemented.

## Phase 1: Data Models ✅ Complete

All data models are created and match the backend DTOs exactly (1:1 mapping).

### Created Models

#### Common Models
- **`enums.dart`** - Core enums matching backend
  - `QuestionInputType` - 11 input types (text, number, email, phone, date, select, checkbox, radio, file upload)
  - `AssignmentStatus` - active, completed, expired, cancelled
  - `TemplateStatus` - draft, active, archived

#### Template Models (`lib/features/questionnaire/models/template/`)
- **`validation_rules.dart`** - Validation rules for question inputs
- **`question.dart`** - Individual question model with extension methods
- **`section.dart`** - Template section model with question management
- **`template.dart`** - Questionnaire template model with section management

#### Assignment Models (`lib/features/questionnaire/models/assignment/`)
- **`assignment_settings.dart`** - Assignment customization settings
- **`submission_stats.dart`** - Submission statistics and completion tracking
- **`assignment.dart`** - Main TemplateAssignment model with rich metadata

### Generated Files

All models use **Freezed** and **json_serializable** for:
- ✅ Immutable data classes
- ✅ JSON serialization/deserialization
- ✅ Type-safe `copyWith` methods
- ✅ Pattern matching support
- ✅ Equality and hash code

Total files: **22**
- 8 source `.dart` files
- 7 `.freezed.dart` generated files
- 7 `.g.dart` generated files

### Model Features

#### Extension Methods
Each model includes useful extension methods:

**Question Extensions:**
- `effectivePlaceholder` - Get custom or default placeholder
- `supportsOptions` - Check if input type supports options
- `hasValidOptions` - Validate options are provided

**Section Extensions:**
- `questionCount` - Get actual question count
- `requiredQuestionCount` - Count required questions
- `getQuestionByKey()` - Find question by key
- `sortedQuestions` - Get questions sorted by order

**Template Extensions:**
- `sectionCount` - Get actual section count
- `totalQuestionCount` - Total questions across sections
- `sortedSections` - Get sections sorted by order
- `getSectionByKey()` - Find section by key
- `isActive` / `isDraft` - Status checks

**TemplateAssignment Extensions:**
- `effectiveTitle` - Get custom or template title
- `isActive` / `isOverdue` - Status checks
- `daysUntilDue` - Days until due date
- `isSectionHidden()` - Check if section is hidden
- `visibleSections` - Get visible sections
- `completionPercentage` - Get completion rate

## Phase 2: API Layer ✅ Complete

Successfully implemented API client layer with full backend integration.

### Created Files

**API Endpoints** - [api_constants.dart](../../core/constants/api_constants.dart:19-26)
- `channelQuestionnaireAssignments(channelId)` - GET/POST assignments
- `questionnaireAssignment(channelId, assignmentId)` - GET/PUT/DELETE assignment
- `branding` - GET organization branding

**Domain Exceptions** - [questionnaire_exceptions.dart](data/exceptions/questionnaire_exceptions.dart)
- `QuestionnaireNotFoundException` - 404 errors
- `QuestionnaireAlreadyCompletedException` - 409 duplicate submission
- `QuestionnaireExpiredException` - 410 expired assignment
- `InvalidQuestionnaireResponseException` - Validation errors
- `BrandingNotFoundException` - Missing branding config

**API Service** - [questionnaire_api_client.dart](data/services/questionnaire_api_client.dart)
- `getChannelAssignments(channelId)` - Fetch all assignments for channel
- `getAssignment(channelId, assignmentId)` - Fetch specific assignment
- `updateAssignmentStatus(channelId, assignmentId, status)` - Update assignment state
- `deleteAssignment(channelId, assignmentId)` - Remove assignment
- `getBranding()` - Fetch organization theme/branding

### Infrastructure Reused

✅ **DioClient** - Existing HTTP client with JWT auto-authentication
✅ **Token Management** - Auto token refresh on 401 responses
✅ **Error Handling** - Existing exception system (`ServerException`, `ValidationException`, `NetworkException`)
✅ **Request Interceptors** - Auth header injection, logging, error handling
✅ **Timeouts** - 30s configured for all requests

### API Features

- **Automatic JWT Auth** - Tokens automatically attached to all requests
- **Error Transformation** - HTTP errors mapped to domain-specific exceptions
- **Type Safety** - Full type safety with Dart generics
- **Status Management** - Track assignment lifecycle (active/completed/expired)
- **Branding Integration** - Fetch organization theme for questionnaire UI

## Phase 3: Service Layer ✅ Complete

Successfully implemented business logic layer with model transformation and caching.

### Created Files

**Service Layer** - [questionnaire_service.dart](data/services/questionnaire_service.dart)

**Core Features:**
- `getAssignment(channelId, assignmentId, {forceRefresh})` - Get assignment with caching
- `getChannelAssignments(channelId, {forceRefresh})` - Get all channel assignments
- `updateAssignmentStatus(channelId, assignmentId, status)` - Update with cache invalidation
- `deleteAssignment(channelId, assignmentId)` - Delete with cache invalidation
- `getBranding()` - Get organization branding

**Helper Methods:**
- `validateAssignment(assignment)` - Validate assignment structure
- `validateTemplate(template)` - Validate template structure
- `getActiveAssignments(channelId)` - Filter active assignments
- `getOverdueAssignments(channelId)` - Filter overdue assignments
- `isSectionVisible(assignment, sectionKey)` - Check section visibility
- `getVisibleSections(assignment)` - Get visible sections list
- `getCompletionStats(assignment)` - Extract completion statistics

**Cache Management:**
- `clearCache()` - Clear all cached data
- `clearChannelCache(channelId)` - Clear channel-specific cache

### Service Layer Features

- **Model Transformation** - JSON → Domain models (TemplateAssignment)
- **In-Memory Caching** - 5-minute TTL for assignments and channel lists
- **Cache Invalidation** - Automatic cache clearing on updates/deletes
- **Validation Logic** - Ensures data integrity before returning
- **Business Logic** - Filtering, statistics, visibility rules
- **Error Handling** - Domain-specific exceptions from API client

### Caching Strategy

**Cache Keys:**
- Single assignment: `{channelId}:{assignmentId}`
- Channel assignments: `channel:{channelId}`

**Cache Duration:** 5 minutes

**Cache Invalidation:**
- Update/Delete operations invalidate affected caches
- Manual cache clearing available via `clearCache()` methods

## Architecture Compliance

✅ **Clean Architecture** - Models separated from business logic
✅ **1:1 Backend Mapping** - Direct JSON serialization with backend
✅ **Type Safety** - Full Dart type safety with Freezed
✅ **Future-Proof** - Easy to extend with new backend features
✅ **No Mapping Layer** - Direct deserialization via code generation
✅ **Infrastructure Reuse** - Leverages existing DioClient and auth system
✅ **Domain Exceptions** - Feature-specific error handling
✅ **Service Layer** - Business logic and validation separated from API calls
✅ **Caching Strategy** - In-memory caching with TTL and invalidation

## Next Steps (Phase 4)

1. **Phase 4: State Management**
   - Create `providers/questionnaire_provider.dart`
   - Integrate with Riverpod
   - Add loading and error states

2. **Phase 5: UI Widgets**
   - Create presentation layer widgets
   - Implement questionnaire rendering
   - Handle user interactions

## Verification

```bash
# All models compile successfully
flutter analyze lib/features/questionnaire/
# Result: No issues found!

# Generated code is up to date
flutter pub run build_runner build --delete-conflicting-outputs
# Result: Built with build_runner in 31s; wrote 24 outputs.
```

## Usage Examples

### Service Layer Usage

```dart
import 'package:smartconnect_flutter/features/questionnaire/data/services/questionnaire_service.dart';
import 'package:smartconnect_flutter/core/network/dio_client.dart';

// Initialize service (typically done via Riverpod provider)
final service = QuestionnaireService(dioClient: dioClient);

// Get assignment with caching (uses cache if < 5 min old)
try {
  final assignment = await service.getAssignment(
    channelId: 'channel-123',
    assignmentId: 'assign-456',
  );

  // Assignment is automatically validated
  print('Title: ${assignment.effectiveTitle}');
  print('Due in ${assignment.daysUntilDue} days');

  // Get visible sections (filters hidden sections)
  final sections = service.getVisibleSections(assignment);
  print('Visible sections: ${sections.length}');

  // Get completion stats
  final stats = service.getCompletionStats(assignment);
  print('Completion: ${stats['completionPercentage']}%');

} on QuestionnaireNotFoundException catch (e) {
  print('Questionnaire not found: ${e.message}');
} on NetworkException catch (e) {
  print('Network error: ${e.message}');
}

// Force refresh (bypass cache)
final freshAssignment = await service.getAssignment(
  channelId: 'channel-123',
  assignmentId: 'assign-456',
  forceRefresh: true,
);

// Get all assignments for a channel
final allAssignments = await service.getChannelAssignments(
  channelId: 'channel-123',
);

// Get only active assignments
final activeAssignments = await service.getActiveAssignments(
  channelId: 'channel-123',
);

// Get overdue assignments
final overdueAssignments = await service.getOverdueAssignments(
  channelId: 'channel-123',
);

// Update assignment status (invalidates cache)
await service.updateAssignmentStatus(
  channelId: 'channel-123',
  assignmentId: 'assign-456',
  status: 'completed',
);

// Delete assignment (invalidates cache)
await service.deleteAssignment(
  channelId: 'channel-123',
  assignmentId: 'assign-456',
);

// Clear all cache
service.clearCache();

// Clear cache for specific channel
service.clearChannelCache('channel-123');
```

### Model Usage

```dart
import 'package:smartconnect_flutter/features/questionnaire/models/assignment/assignment.dart';

// Parse from backend JSON response
final assignment = TemplateAssignment.fromJson(jsonData);

// Access data with null safety
print(assignment.effectiveTitle);
print(assignment.daysUntilDue);
print(assignment.completionPercentage);

// Get visible sections
final sections = assignment.visibleSections;
for (final section in sections) {
  print('Section: ${section.title}');
  for (final question in section.sortedQuestions) {
    print('  Question: ${question.questionText}');
    print('  Type: ${question.inputType}');
    print('  Placeholder: ${question.effectivePlaceholder}');
  }
}

// Check assignment status
if (assignment.isOverdue) {
  print('Assignment is overdue!');
} else if (assignment.isActive) {
  print('Assignment is active');
}
```

## Files Structure

```
lib/features/questionnaire/
└── data/                                        # Data Layer (Phase 1, 2 & 3)
    ├── models/                                  # Phase 1: Domain Models
    │   ├── common/
    │   │   └── enums.dart                      # Enums
    │   ├── template/
    │   │   ├── validation_rules.dart           # + .freezed.dart + .g.dart
    │   │   ├── question.dart                   # + .freezed.dart + .g.dart
    │   │   ├── section.dart                    # + .freezed.dart + .g.dart
    │   │   └── template.dart                   # + .freezed.dart + .g.dart
    │   └── assignment/
    │       ├── assignment_settings.dart        # + .freezed.dart + .g.dart
    │       ├── submission_stats.dart           # + .freezed.dart + .g.dart
    │       └── assignment.dart                 # + .freezed.dart + .g.dart
    ├── exceptions/                              # Phase 2: Domain Exceptions
    │   └── questionnaire_exceptions.dart
    └── services/                                # Phase 2 & 3: API & Service
        ├── questionnaire_api_client.dart       # API client (HTTP calls)
        └── questionnaire_service.dart          # Service layer (business logic)
```

### External Files Modified

```
lib/core/
└── constants/
    └── api_constants.dart                       # Added questionnaire endpoints
```

---

**Implementation Date:** 2025-10-07
**Status:** ✅ Phase 1, 2 & 3 Complete - Ready for Phase 4 (State Management)
**Analysis Result:** No issues found
