# Channel Questionnaire Page Enhancements

**Document Version:** 1.0
**Date:** 2025-10-22
**Status:** Design Specification
**Related:** Phase 4 Questionnaire Implementation

---

## Overview

This document specifies two new features to integrate questionnaires into the channel experience:

1. **View Questionnaires** - Display all questionnaires assigned to a channel
2. **Assign Questionnaire** - Enable org admins to assign questionnaires to channels

These features bridge the gap between channel management and questionnaire functionality, creating a seamless user experience.

---

## Feature 1: View Questionnaires Assigned to Channel

### User Story
**As a** channel member
**I want to** view all questionnaires assigned to my channel
**So that** I can complete them and track their due dates

### Use Cases

#### UC-1.1: View Assignment List
**Actor:** Channel Member (any role)
**Preconditions:**
- User is authenticated
- User is a member of the channel
- User is viewing the channel detail screen

**Main Flow:**
1. User navigates to channel detail page
2. System displays "Questionnaires" section below "Members"
3. System fetches assignments via `QuestionnaireService.getChannelAssignments(channelId)`
4. System displays list of assignment cards with:
   - Questionnaire title (custom or template title)
   - Status badge (Active/Overdue/Completed)
   - Due date (if set)
   - Progress indicator (e.g., "3/10 members completed")
   - Completion rate progress bar
5. User taps on an assignment card
6. System navigates to questionnaire welcome screen

**Alternative Flows:**
- **1a. No Assignments:** Display empty state message "No questionnaires assigned to this channel"
- **3a. Network Error:** Display error message with retry button
- **3b. Cache Available:** Show cached data while fetching fresh data in background

#### UC-1.2: Filter by Status
**Actor:** Channel Member
**Main Flow:**
1. User views questionnaires section
2. System shows filter chips: "All", "Active", "Overdue", "Completed"
3. User selects filter (default: "All")
4. System filters assignments client-side using `assignment.status` and `assignment.isOverdue`

#### UC-1.3: Pull to Refresh
**Actor:** Channel Member
**Main Flow:**
1. User pulls down on questionnaires section
2. System calls `getChannelAssignments(forceRefresh: true)`
3. System updates UI with fresh data

---

### UI Design Specification

#### Layout Structure
```
Channel Detail Screen
├── AppBar (existing)
├── ScrollView
│   ├── Channel Header Card (existing)
│   ├── Members Section (existing)
│   ├── ✨ Questionnaires Section (NEW)
│   │   ├── Section Header
│   │   │   ├── Title: "Questionnaires"
│   │   │   └── [Assign Button] (admin only) → Feature 2
│   │   ├── Filter Chips Row (All/Active/Overdue/Completed)
│   │   └── Assignments List
│   │       └── QuestionnaireAssignmentCard (0 to N)
│   └── Actions Section (existing)
```

#### QuestionnaireAssignmentCard Design

**Component:** `lib/features/questionnaire/presentation/widgets/questionnaire_assignment_card.dart`

**Visual Structure:**
```
┌─────────────────────────────────────────────────┐
│ [Icon]  Title                    [Status Badge] │
│         Due: Oct 25, 2025             🔴        │
│                                                  │
│ Progress: 3/10 members completed                │
│ ████████░░░░░░░░░░░░░░░░░ 30%                  │
│                                                  │
│ [Tap to complete →]                             │
└─────────────────────────────────────────────────┘
```

**Fields:**
- **Icon:** Assignment type icon (questionnaire icon)
- **Title:** `assignment.effectiveTitle` (custom or template title)
- **Status Badge:** Color-coded based on status
  - 🟢 Green "Active" - Active and not overdue
  - 🔴 Red "Overdue" - Active and past due date
  - 🟡 Yellow "Due Soon" - Active and due within 3 days
  - ⚪ Grey "Completed" - Status is completed
- **Due Date:** Formatted as "Due: MMM DD, YYYY" or "No due date"
- **Progress Text:** `${submissionStats.totalSubmissions}/${submissionStats.totalEligibleUsers} members completed`
- **Progress Bar:** Linear progress indicator showing completion rate
- **Tap Action:** Navigate to questionnaire welcome screen using `RouteNames.buildQuestionnaireWelcome(channelId, assignmentId)`

**Interactions:**
- **Tap Card:** Navigate to questionnaire
- **Long Press:** Show context menu (future enhancement: share, remind members)

**States:**
- **Normal:** Default appearance
- **Pressed:** Material ripple effect
- **Disabled:** Greyed out (if assignment is archived/deleted)

---

### Technical Implementation

#### Data Flow
```
ChannelDetailScreen
    ↓ channelId
channelQuestionnairesProvider (Riverpod)
    ↓ calls
QuestionnaireService.getChannelAssignments()
    ↓ returns
List<TemplateAssignment>
    ↓ displays
QuestionnaireAssignmentCard (widget)
```

#### Provider Implementation

**File:** `lib/features/questionnaire/presentation/providers/questionnaire_provider.dart` (extend existing)

**✅ Reuse Strategy:** Extend existing `questionnaire_provider.dart` instead of creating new file
- Reuses `questionnaireServiceProvider` (already defined in same file)
- Follows same pattern as `questionnaireProvider` (single assignment loader)
- Consistent architecture for assignment-related providers

```dart
/// Provider for loading all assignments for a channel
/// Add to existing questionnaire_provider.dart file
@riverpod
class ChannelQuestionnaires extends _$ChannelQuestionnaires {
  @override
  Future<List<TemplateAssignment>> build({
    required String channelId,
  }) async {
    final service = ref.read(questionnaireServiceProvider);
    return await service.getChannelAssignments(
      channelId: channelId,
    );
  }

  /// Refresh assignments list from the API
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(questionnaireServiceProvider);
      return await service.getChannelAssignments(
        channelId: channelId,
        forceRefresh: true,
      );
    });
  }
}
```

**Features:**
- Auto-caching via Riverpod (5-minute cache from service layer)
- Auto-refresh when channelId changes
- Error handling with AsyncValue
- Manual refresh method with forceRefresh flag
- Consistent with existing `questionnaireProvider` pattern

#### API Endpoint (Already Implemented)
- **Endpoint:** `GET /api/channels/:channelId/questionnaire-assignments`
- **Service Method:** `QuestionnaireService.getChannelAssignments()`
- **Response:** `List<TemplateAssignment>` with nested `template` and `submissionStats`

#### Color Scheme (Material 3)
- **Active:** `colorScheme.primary` (blue)
- **Overdue:** `colorScheme.error` (red)
- **Due Soon:** `colorScheme.tertiary` (yellow/amber)
- **Completed:** `colorScheme.surfaceVariant` (grey)

---

### Acceptance Criteria

#### AC-1.1: Display Assignments
- [ ] Questionnaires section appears below Members section
- [ ] All assignments for channel are fetched and displayed
- [ ] Each card shows title, status, due date, and progress
- [ ] Status badge color matches assignment state
- [ ] Progress bar accurately reflects completion rate

#### AC-1.2: Navigation
- [ ] Tapping card navigates to questionnaire welcome screen
- [ ] Navigation passes correct channelId and assignmentId
- [ ] Back navigation returns to channel detail screen

#### AC-1.3: Empty State
- [ ] "No questionnaires assigned" message shown when list is empty
- [ ] Message is centered and styled appropriately

#### AC-1.4: Error Handling
- [ ] Network errors show error message with retry button
- [ ] Retry button refetches assignments
- [ ] Loading state shows progress indicator

#### AC-1.5: Performance
- [ ] Assignments are cached for 5 minutes
- [ ] Cached data loads instantly on revisit
- [ ] Pull-to-refresh forces fresh data fetch

---

## Feature 2: Assign Questionnaire to Channel (Admin Only)

### User Story
**As an** organization admin
**I want to** assign questionnaires to channels
**So that** channel members can complete them

### Use Cases

#### UC-2.1: Open Assignment Dialog
**Actor:** Org Admin (ChannelMemberRole.admin)
**Preconditions:**
- User has admin role in channel
- User is viewing channel detail screen

**Main Flow:**
1. User views Questionnaires section
2. System checks user's role in `channelMembers` state
3. If role is `admin`, system displays "Assign" button in section header
4. User taps "Assign" button
5. System opens assignment bottom sheet dialog

**Alternative Flows:**
- **2a. User Not Admin:** Button is hidden

#### UC-2.2: Select and Assign Questionnaire
**Actor:** Org Admin
**Main Flow:**
1. User opens assignment dialog
2. System fetches all organization templates via new endpoint
3. System displays list of available templates
4. User selects a template
5. User optionally sets:
   - Custom title (overrides template title)
   - Custom instructions
   - Due date (date picker)
   - Assignment settings (allow editing, partial submissions)
6. User taps "Assign" button
7. System validates input (template selected)
8. System calls `POST /api/channels/:channelId/questionnaire-assignments`
9. System shows success snackbar
10. System invalidates questionnaires cache and refreshes list
11. System closes dialog

**Alternative Flows:**
- **7a. No Template Selected:** Show error "Please select a template"
- **8a. Network Error:** Show error snackbar with retry option
- **8b. Already Assigned:** Show warning "This template is already assigned"

#### UC-2.3: Remove Assignment (Future Enhancement)
**Actor:** Org Admin
**Main Flow:**
1. User long-presses on assignment card
2. System shows context menu with "Remove" option
3. User confirms removal
4. System calls `DELETE /api/channels/:channelId/questionnaire-assignments/:assignmentId`
5. System updates list

---

### UI Design Specification

#### Assign Button
**Location:** Questionnaires section header, right side
**Visibility:** Only shown if current user has `ChannelMemberRole.admin`
**Style:** `TextButton.icon` with plus icon
**Label:** "Assign"

#### Assignment Bottom Sheet

**Component:** `lib/features/questionnaire/presentation/dialogs/assign_questionnaire_dialog.dart`

**Visual Structure:**
```
┌──────────────────────────────────────────────────┐
│ Assign Questionnaire                        [X]  │
├──────────────────────────────────────────────────┤
│                                                   │
│ Select Template *                                 │
│ ┌──────────────────────────────────────────────┐ │
│ │ [Dropdown] Select a template...            ▼│ │
│ └──────────────────────────────────────────────┘ │
│                                                   │
│ Custom Title (Optional)                           │
│ ┌──────────────────────────────────────────────┐ │
│ │ [TextField] Override template title         │ │
│ └──────────────────────────────────────────────┘ │
│                                                   │
│ Instructions (Optional)                           │
│ ┌──────────────────────────────────────────────┐ │
│ │ [TextField] Additional instructions          │ │
│ │              for members...                  │ │
│ └──────────────────────────────────────────────┘ │
│                                                   │
│ Due Date (Optional)                               │
│ ┌──────────────────────────────────────────────┐ │
│ │ [DatePicker] Select due date            [📅]│ │
│ └──────────────────────────────────────────────┘ │
│                                                   │
│ Settings                                          │
│ ☑ Allow partial submissions                      │
│ ☑ Allow response editing                         │
│                                                   │
│ [Cancel]                    [Assign Questionnaire]│
└──────────────────────────────────────────────────┘
```

**Fields:**
1. **Template Dropdown** (Required)
   - Fetches templates via `GET /api/questionnaires/templates`
   - Shows template title and description
   - Searchable/filterable

2. **Custom Title** (Optional)
   - Text field
   - Max 100 characters
   - Overrides template title

3. **Instructions** (Optional)
   - Multi-line text field
   - Max 500 characters
   - Shown on welcome screen

4. **Due Date** (Optional)
   - Date picker
   - Minimum: Current date
   - Shows formatted date

5. **Settings Checkboxes**
   - Allow partial submissions (default: true)
   - Allow response editing (default: true)

6. **Actions**
   - Cancel: Close dialog
   - Assign: Submit assignment

---

### Technical Implementation

#### New API Endpoints Required

##### 1. Get Organization Templates
```
GET /api/questionnaires/templates
Authorization: Bearer <JWT>

Response:
[
  {
    "id": "template-123",
    "title": "Employee Feedback",
    "description": "Quarterly feedback questionnaire",
    "organizationId": "org-456",
    "sections": [...],
    "createdAt": "2025-01-15T10:00:00Z"
  }
]
```

##### 2. Assign Template to Channel
```
POST /api/channels/:channelId/questionnaire-assignments
Authorization: Bearer <JWT>

Request Body:
{
  "templateId": "template-123",
  "customTitle": "Q4 Feedback Survey",       // optional
  "customInstructions": "Please complete...", // optional
  "dueDate": "2025-11-01T23:59:59Z",         // optional
  "allowPartialSubmissions": true,
  "allowResponseEditing": true,
  "maxResponsesPerUser": 1
}

Response:
{
  "id": "assignment-789",
  "organizationId": "org-456",
  "templateId": "template-123",
  "channelId": "channel-101",
  "assignedBy": "user-202",
  "status": "active",
  "dueDate": "2025-11-01T23:59:59Z",
  "customTitle": "Q4 Feedback Survey",
  "customInstructions": "Please complete...",
  "allowPartialSubmissions": true,
  "allowResponseEditing": true,
  "maxResponsesPerUser": 1,
  "createdAt": "2025-10-22T14:30:00Z",
  "updatedAt": "2025-10-22T14:30:00Z"
}
```

#### Data Models

**Template Model** (New)
**File:** `lib/features/questionnaire/data/models/template/template_list_item.dart`

```dart
@freezed
class TemplateListItem with _$TemplateListItem {
  const factory TemplateListItem({
    required String id,
    required String title,
    String? description,
    required String organizationId,
    required DateTime createdAt,
  }) = _TemplateListItem;

  factory TemplateListItem.fromJson(Map<String, dynamic> json) =>
      _$TemplateListItemFromJson(json);
}
```

**Assignment Request Model** (New)
**File:** `lib/features/questionnaire/data/models/assignment/assignment_request.dart`

```dart
@freezed
class AssignmentRequest with _$AssignmentRequest {
  const factory AssignmentRequest({
    required String templateId,
    String? customTitle,
    String? customInstructions,
    DateTime? dueDate,
    @Default(true) bool allowPartialSubmissions,
    @Default(true) bool allowResponseEditing,
    @Default(1) int maxResponsesPerUser,
  }) = _AssignmentRequest;

  Map<String, dynamic> toJson() => {
    'templateId': templateId,
    if (customTitle != null) 'customTitle': customTitle,
    if (customInstructions != null) 'customInstructions': customInstructions,
    if (dueDate != null) 'dueDate': dueDate!.toIso8601String(),
    'allowPartialSubmissions': allowPartialSubmissions,
    'allowResponseEditing': allowResponseEditing,
    'maxResponsesPerUser': maxResponsesPerUser,
  };
}
```

#### Service Layer Extension

**File:** `lib/features/questionnaire/data/services/questionnaire_service.dart`

Add methods:
```dart
/// Fetch all organization templates (admin only)
Future<List<TemplateListItem>> getOrganizationTemplates() async {
  final response = await _apiClient.get('/api/questionnaires/templates');
  return (response.data as List)
      .map((json) => TemplateListItem.fromJson(json))
      .toList();
}

/// Assign questionnaire to channel (admin only)
Future<TemplateAssignment> assignQuestionnaireToChannel({
  required String channelId,
  required AssignmentRequest request,
}) async {
  final response = await _apiClient.post(
    '/api/channels/$channelId/questionnaire-assignments',
    data: request.toJson(),
  );

  // Invalidate channel assignments cache
  clearChannelCache(channelId);

  return TemplateAssignment.fromJson(response.data);
}
```

#### Provider Implementation

**File:** `lib/features/questionnaire/presentation/providers/template_assignment_provider.dart` (new file)

**✅ New File Strategy:** Create separate provider file for template/assignment operations
- Different domain from assignment viewing (Feature 1)
- Handles admin-only operations (template listing + assignment creation)
- Reuses `questionnaireServiceProvider` from `questionnaire_provider.dart`

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/template/template_list_item.dart';
import '../../data/models/assignment/assignment_request.dart';
import '../../data/models/assignment/assignment.dart';
import 'questionnaire_provider.dart';

part 'template_assignment_provider.g.dart';

/// Provider for loading organization templates (admin only)
@riverpod
class OrganizationTemplates extends _$OrganizationTemplates {
  @override
  Future<List<TemplateListItem>> build() async {
    final service = ref.read(questionnaireServiceProvider);
    return await service.getOrganizationTemplates();
  }
}

/// Provider for assigning questionnaires to channels (admin only)
@riverpod
class AssignQuestionnaire extends _$AssignQuestionnaire {
  @override
  FutureOr<void> build() {}

  Future<void> assign({
    required String channelId,
    required AssignmentRequest request,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(questionnaireServiceProvider);
      await service.assignQuestionnaireToChannel(
        channelId: channelId,
        request: request,
      );

      // Invalidate channel assignments list to trigger refresh
      ref.invalidate(channelQuestionnairesProvider(channelId: channelId));
    });
  }
}
```

#### Permission Check Logic

**In Channel Detail Screen:**
```dart
Widget _buildQuestionnairesSection(BuildContext context) {
  final channelMembers = ref.watch(channelMembersNotifierProvider);
  final currentUserId = ref.watch(authProvider).valueOrNull?.user.id;

  // Check if current user is admin
  final isAdmin = channelMembers.valueOrNull?.any(
    (member) => member.user.id == currentUserId &&
                member.role == ChannelMemberRole.admin
  ) ?? false;

  return Column(
    children: [
      Row(
        children: [
          Text('Questionnaires', style: titleStyle),
          Spacer(),
          if (isAdmin)
            TextButton.icon(
              onPressed: () => _showAssignDialog(context),
              icon: Icon(Icons.add),
              label: Text('Assign'),
            ),
        ],
      ),
      // ... assignments list
    ],
  );
}
```

---

### Acceptance Criteria

#### AC-2.1: Permission Check
- [ ] "Assign" button only visible to users with `ChannelMemberRole.admin`
- [ ] Non-admin users cannot see or access assignment dialog
- [ ] Backend validates admin role on POST request

#### AC-2.2: Template Selection
- [ ] All organization templates are fetched and displayed
- [ ] Template dropdown shows title and description
- [ ] Template selection is required (validation)

#### AC-2.3: Assignment Creation
- [ ] Form validates required fields (template)
- [ ] Custom title overrides template title if provided
- [ ] Due date cannot be in the past
- [ ] Settings checkboxes default to true
- [ ] POST request sends correct data format

#### AC-2.4: Success Flow
- [ ] Success snackbar shows "Questionnaire assigned successfully"
- [ ] Assignments list refreshes automatically
- [ ] New assignment appears at top of list
- [ ] Dialog closes after successful assignment

#### AC-2.5: Error Handling
- [ ] Network errors show error snackbar
- [ ] Duplicate assignments show warning message
- [ ] Form validation errors highlight fields
- [ ] User can retry after error

---

## Data Models Reference

### TemplateAssignment (Existing)
```dart
class TemplateAssignment {
  final String id;
  final String organizationId;
  final String templateId;
  final String channelId;
  final String assignedBy;
  final AssignmentStatus status;  // active, paused, completed, cancelled
  final DateTime? dueDate;
  final String? customInstructions;
  final String? customTitle;
  final bool allowPartialSubmissions;
  final bool allowResponseEditing;
  final int maxResponsesPerUser;
  final AssignmentSettings? assignmentSettings;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Template? template;
  final SubmissionStats? submissionStats;
}
```

### SubmissionStats (Existing)
```dart
class SubmissionStats {
  final int totalEligibleUsers;
  final int totalSubmissions;
  final int totalInProgress;
  final double completionRate;  // 0.0 to 1.0
  final DateTime? lastSubmissionAt;
}
```

### AssignmentStatus (Existing)
```dart
enum AssignmentStatus {
  active,      // Can be completed
  paused,      // Temporarily disabled
  completed,   // Closed for submissions
  cancelled    // Permanently cancelled
}
```

---

## Implementation Checklist

### Phase 1: Feature 1 - View Questionnaires
- [ ] Extend `questionnaire_provider.dart` with `channelQuestionnairesProvider` (✅ reuse existing file)
- [ ] Run code generation: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] Create `QuestionnaireAssignmentCard` widget
- [ ] Add questionnaires section to `channel_detail_screen.dart`
- [ ] Implement status badge colors and logic
- [ ] Implement progress bar with completion rate
- [ ] Add empty state UI
- [ ] Add error state with retry button
- [ ] Add loading state
- [ ] Implement navigation to questionnaire welcome screen
- [ ] Test with various assignment states (active/overdue/completed)

### Phase 2: Feature 2 - Assign Questionnaire
- [ ] Define new API endpoints in `api_constants.dart`
- [ ] Create `TemplateListItem` model with freezed
- [ ] Create `AssignmentRequest` model with freezed
- [ ] Update `QuestionnaireApiClient` with new endpoints
- [ ] Update `QuestionnaireService` with template and assignment methods
- [ ] Create `template_assignment_provider.dart` with both providers (🆕 new file)
- [ ] Run code generation: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] Create `AssignQuestionnaireDialog` bottom sheet
- [ ] Implement template dropdown/list
- [ ] Implement form fields (title, instructions, due date)
- [ ] Implement settings checkboxes
- [ ] Add form validation
- [ ] Implement permission check (admin only)
- [ ] Add "Assign" button to questionnaires section header
- [ ] Implement success/error handling
- [ ] Test assignment flow end-to-end

### Phase 3: Testing
- [ ] Unit tests for providers
- [ ] Unit tests for service methods
- [ ] Widget tests for `QuestionnaireAssignmentCard`
- [ ] Widget tests for `AssignQuestionnaireDialog`
- [ ] Integration test for view questionnaires flow
- [ ] Integration test for assign questionnaire flow
- [ ] Test permission logic (admin vs non-admin)
- [ ] Test error scenarios (network failure, validation)

### Phase 4: Documentation
- [ ] Update API documentation with new endpoints
- [ ] Add code comments for new components
- [ ] Update CLAUDE.md with new features
- [ ] Create backend API contract for team

---

## Dependencies

### Backend Requirements
- ✅ `GET /api/channels/:channelId/questionnaire-assignments` (Already exists)
- ❌ `GET /api/questionnaires/templates` (Needs implementation)
- ❌ `POST /api/channels/:channelId/questionnaire-assignments` (Needs implementation)
- ⚠️ Permission middleware for admin-only endpoints

### Frontend Requirements
- ✅ QuestionnaireService with `getChannelAssignments()` (Already exists)
- ✅ TemplateAssignment model (Already exists)
- ✅ Channel member role enum (Already exists)
- ✅ Routing helpers for questionnaire screens (Already exists)
- ✅ `questionnaireServiceProvider` (Already exists - reuse for both features)
- ✅ `questionnaireProvider` pattern (Already exists - extend for channel assignments)
- ❌ Template list endpoint and models (Needs implementation)
- ❌ Assignment creation endpoint (Needs implementation)

---

## Future Enhancements

### Phase 3: Advanced Features
- **Remove Assignment:** Long-press context menu to delete assignment
- **Edit Assignment:** Update due date or settings after creation
- **Duplicate Detection:** Warn if template already assigned to channel
- **Search/Filter Templates:** Improve template selection UX
- **Assignment Preview:** Preview questionnaire before assigning
- **Bulk Assignment:** Assign to multiple channels at once
- **Scheduled Assignment:** Set future activation date
- **Reminders:** Send notifications for upcoming due dates
- **Analytics:** View completion trends and statistics
- **Assignment History:** Track assignment lifecycle

### Phase 4: Notifications
- Push notification when new questionnaire is assigned
- Reminder notifications before due date
- Completion confirmation notifications

---

## References

- [Phase 4 Progress Update](./PHASE_4_PROGRESS_UPDATE.md)
- [Questionnaire UX Design Spec](./QUESTIONNAIRE_UX_DESIGN_SPEC.md)
- [QuestionnaireService](../../lib/features/questionnaire/data/services/questionnaire_service.dart)
- [Channel Detail Screen](../../lib/features/channels/presentation/screens/channel_detail_screen.dart)
- [Route Names](../../lib/shared/routing/route_names.dart)
