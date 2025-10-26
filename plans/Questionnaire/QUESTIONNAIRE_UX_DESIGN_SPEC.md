# Questionnaire Flow UX - Design Specification

**Version:** 2.1
**Date:** 2025-10-09
**Status:** Design Phase - Clean 3-Page Flow (Final)
**Author:** System Architect

---

## Table of Contents

1. [Overview](#overview)
2. [Architecture](#architecture)
3. [State Management](#state-management)
4. [Page 1: Welcome Page](#page-1-welcome-page)
5. [Page 2: Questionnaire Page](#page-2-questionnaire-page)
6. [Page 3: Review Page](#page-3-review-page)
7. [Navigation Flow](#navigation-flow)
8. [Response Storage Strategy](#response-storage-strategy)
9. [Widget Reuse Strategy](#widget-reuse-strategy)
10. [Implementation Checklist](#implementation-checklist)

---

## Overview

### Purpose
Create a clean, focused questionnaire flow with three distinct pages:
1. **Welcome Page** - Introduction and section overview
2. **Questionnaire Page** - Focused single-question interface
3. **Review Page** - Section completion review with edit capability

### Key Requirements
- ✅ Clean, minimal interface (one question at a time)
- ✅ Dedicated review page after each section
- ✅ Reuse existing widgets (QuestionInput, etc.)
- ✅ Riverpod for state management
- ✅ Client-side response storage (no backend persistence in this phase)
- ✅ Section-based organization
- ✅ Material Design 3 theming

### Design Principles
- **Focus** - Show only current question, eliminate distractions
- **Progressive Review** - Review after each section, not during
- **Clear Separation** - Entry → Answer → Review cycle
- **Edit Capability** - Full review and edit on dedicated page
- **Responsive Design** - Works on mobile, tablet, and desktop

---

## Architecture

### Feature Structure

```
lib/features/questionnaire/
├── data/
│   ├── models/                          # ✅ Already implemented
│   │   ├── common/enums.dart
│   │   ├── template/                    # Question, Section, Template
│   │   ├── assignment/                  # Assignment, Settings, Stats
│   │   └── response/                    # 🆕 NEW - Response models
│   │       ├── question_response.dart   # Single question response
│   │       ├── section_response.dart    # Section responses
│   │       └── questionnaire_response.dart # Full questionnaire response
│   ├── services/                        # ✅ Already implemented
│   │   ├── questionnaire_service.dart
│   │   └── questionnaire_api_client.dart
│   └── exceptions/                      # ✅ Already implemented
│       └── questionnaire_exceptions.dart
│
├── presentation/
│   ├── providers/                       # 🆕 NEW - Riverpod providers
│   │   ├── questionnaire_provider.dart  # Assignment loading & caching
│   │   ├── questionnaire_response_provider.dart # Response state management
│   │   └── questionnaire_navigation_provider.dart # Navigation state
│   │
│   ├── screens/                         # 🆕 NEW - Main pages (3 pages)
│   │   ├── questionnaire_welcome_screen.dart  # Page 1 - Welcome
│   │   ├── questionnaire_screen.dart          # Page 2 - Single question
│   │   └── questionnaire_review_screen.dart   # Page 3 - Section review
│   │
│   └── widgets/                         # ✅ Partially implemented, needs extension
│       ├── question_input/              # ✅ Reuse
│       ├── branding_header.dart         # ✅ Reuse
│       ├── progress_indicator.dart      # ✅ Reuse
│       ├── section_list_card.dart       # 🆕 NEW - Welcome page section cards
│       ├── question_input_card.dart     # 🆕 NEW - Questionnaire page (input)
│       ├── question_answer_card.dart    # 🆕 NEW - Review page (Q&A display)
│       └── section_review_card.dart     # 🆕 NEW - Review page section header
```

---

## State Management

### Riverpod Providers Architecture

#### 1. **QuestionnaireProvider** - Assignment Data
**File:** `lib/features/questionnaire/presentation/providers/questionnaire_provider.dart`

**Responsibility:** Load and cache TemplateAssignment from API

```dart
@riverpod
class Questionnaire extends _$Questionnaire {
  @override
  Future<TemplateAssignment> build({
    required String channelId,
    required String assignmentId,
  }) async {
    final service = ref.read(questionnaireServiceProvider);
    return await service.getAssignment(
      channelId: channelId,
      assignmentId: assignmentId,
    );
  }

  // Refresh assignment data
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(questionnaireServiceProvider);
      return await service.getAssignment(
        channelId: channelId,
        assignmentId: assignmentId,
        forceRefresh: true,
      );
    });
  }
}

// Service provider
@riverpod
QuestionnaireService questionnaireService(QuestionnaireServiceRef ref) {
  final dioClient = ref.read(dioClientProvider);
  return QuestionnaireService(dioClient: dioClient);
}
```

**State Type:** `AsyncValue<TemplateAssignment>`
**Usage:** Load assignment on screen init, refresh when needed

---

#### 2. **QuestionnaireResponseProvider** - Response State
**File:** `lib/features/questionnaire/presentation/providers/questionnaire_response_provider.dart`

**Responsibility:** Manage user responses (in-memory storage for Phase 4)

```dart
@riverpod
class QuestionnaireResponse extends _$QuestionnaireResponse {
  @override
  QuestionnaireResponseState build({
    required String assignmentId,
  }) {
    return QuestionnaireResponseState(
      assignmentId: assignmentId,
      responses: {},
      completedSections: {},
    );
  }

  // Answer a question
  void answerQuestion({
    required String sectionKey,
    required String questionKey,
    required dynamic value,
  }) {
    state = state.copyWith(
      responses: {
        ...state.responses,
        questionKey: QuestionResponse(
          questionKey: questionKey,
          sectionKey: sectionKey,
          value: value,
          answeredAt: DateTime.now(),
        ),
      },
    );
  }

  // Mark section as completed
  void completeSection(String sectionKey) {
    state = state.copyWith(
      completedSections: {
        ...state.completedSections,
        sectionKey: DateTime.now(),
      },
    );
  }

  // Edit a previous response
  void editResponse({
    required String questionKey,
    required dynamic newValue,
  }) {
    final existing = state.responses[questionKey];
    if (existing != null) {
      state = state.copyWith(
        responses: {
          ...state.responses,
          questionKey: existing.copyWith(
            value: newValue,
            answeredAt: DateTime.now(),
          ),
        },
      );
    }
  }

  // Get response for a question
  QuestionResponse? getResponse(String questionKey) {
    return state.responses[questionKey];
  }

  // Check if section is completed
  bool isSectionCompleted(String sectionKey) {
    return state.completedSections.containsKey(sectionKey);
  }

  // Clear all responses (for testing/reset)
  void clearAll() {
    state = QuestionnaireResponseState(
      assignmentId: assignmentId,
      responses: {},
      completedSections: {},
    );
  }
}

// State model
@freezed
class QuestionnaireResponseState with _$QuestionnaireResponseState {
  const factory QuestionnaireResponseState({
    required String assignmentId,
    required Map<String, QuestionResponse> responses,
    required Map<String, DateTime> completedSections,
  }) = _QuestionnaireResponseState;
}
```

**State Type:** `QuestionnaireResponseState`
**Usage:** Store responses, track completion, enable editing

---

#### 3. **QuestionnaireNavigationProvider** - Navigation State
**File:** `lib/features/questionnaire/presentation/providers/questionnaire_navigation_provider.dart`

**Responsibility:** Track current question, section, and navigation history

```dart
@riverpod
class QuestionnaireNavigation extends _$QuestionnaireNavigation {
  @override
  QuestionnaireNavigationState build({
    required String assignmentId,
  }) {
    return QuestionnaireNavigationState(
      currentSectionIndex: 0,
      currentQuestionIndex: 0,
      navigationHistory: [],
    );
  }

  // Move to next question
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

  // Move to previous question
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

  // Jump to specific question (for editing)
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

  // Reset to beginning
  void reset() {
    state = QuestionnaireNavigationState(
      currentSectionIndex: 0,
      currentQuestionIndex: 0,
      navigationHistory: [],
    );
  }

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

// State model
@freezed
class QuestionnaireNavigationState with _$QuestionnaireNavigationState {
  const factory QuestionnaireNavigationState({
    required int currentSectionIndex,
    required int currentQuestionIndex,
    required List<NavigationPoint> navigationHistory,
  }) = _QuestionnaireNavigationState;
}

@freezed
class NavigationPoint with _$NavigationPoint {
  const factory NavigationPoint({
    required int sectionIndex,
    required int questionIndex,
  }) = _NavigationPoint;
}
```

**State Type:** `QuestionnaireNavigationState`
**Usage:** Track current position, enable back/forward navigation, support editing

---

### Provider Dependencies

```
QuestionnaireScreen
├── Questionnaire Provider → Loads TemplateAssignment
├── QuestionnaireResponse Provider → Stores user answers
└── QuestionnaireNavigation Provider → Tracks current question
```

---

## Page 1: Welcome Page

### Purpose
Introduce the questionnaire and show a preview of all sections to set expectations.

### File Location
`lib/features/questionnaire/presentation/screens/questionnaire_welcome_screen.dart`

### UI Components

#### 1. **App Bar**
- Title: Assignment's effective title (`assignment.effectiveTitle`)
- Back button: Returns to channel/previous screen
- Optional: Assignment status badge (if overdue/active)

#### 2. **Header Section**
- **Branding Header** (reuse existing widget)
  - Organization branding/logo if available
  - Customizable header styling

- **Welcome Message Card**
  - Title: "Welcome to [Questionnaire Name]"
  - Custom instructions: `assignment.customInstructions` (if provided)
  - Default message: "Please complete the following sections. Your responses help us serve you better."
  - Due date indicator (if `assignment.dueDate` exists):
    - "Due in X days" (green if >3 days)
    - "Due soon" (yellow if ≤3 days)
    - "Overdue" (red if past due)

#### 3. **Section List**
Scrollable list of section cards showing:

**Section Card Component** (NEW widget: `SectionListCard`)
- Section icon: Based on completion status
  - ✓ Checkmark (green) - Completed
  - 📝 Pencil (blue) - In progress
  - ⭕ Circle (gray) - Not started
- Section title: `section.title`
- Section description: `section.description` (if provided)
- Question count: "X questions" or "X of Y answered"
- Progress indicator: Linear progress bar (0-100%)
- Tap action: Navigate to questionnaire page, starting at this section

**Visual Design:**
```
┌────────────────────────────────────────┐
│  ✓  Section 1: Personal Information   │
│     Basic details about yourself       │
│     5 questions • Completed            │
│     ████████████████████ 100%          │
└────────────────────────────────────────┘

┌────────────────────────────────────────┐
│  📝  Section 2: Work Experience        │
│     Tell us about your background      │
│     8 questions • 3 of 8 answered      │
│     ████████░░░░░░░░░░░░ 37%           │
└────────────────────────────────────────┘

┌────────────────────────────────────────┐
│  ⭕  Section 3: Preferences             │
│     Your interests and preferences     │
│     6 questions • Not started          │
│     ░░░░░░░░░░░░░░░░░░░░ 0%            │
└────────────────────────────────────────┘
```

#### 4. **Bottom Action Button**
- Primary button: "Start Questionnaire" or "Continue"
  - "Start" if no questions answered
  - "Continue" if partially completed
- Action: Navigate to questionnaire page
  - If in progress: Jump to first unanswered question
  - If new: Start from section 0, question 0

### State Dependencies

**Providers:**
- `questionnaireProvider(channelId, assignmentId)` - Load assignment
- `questionnaireResponseProvider(assignmentId)` - Check response status

**Computed Values:**
- Per section:
  - Total questions: `section.questions.length`
  - Answered questions: Count responses in `responseProvider.state.responses`
  - Completion percentage: `(answered / total) * 100`
  - Status: completed / in-progress / not-started

### Navigation

**Entry Points:**
- From channel detail screen
- From assignment notification
- Route: `/channels/:channelId/questionnaire/:assignmentId/welcome`

**Exit Points:**
- Back button → Previous screen
- "Start/Continue" button → Questionnaire Page
- Section card tap → Questionnaire Page (specific section)

---

## Page 2: Questionnaire Page

### Purpose
Clean, focused interface showing **only the current question** - maximum clarity, zero distractions.

### File Location
`lib/features/questionnaire/presentation/screens/questionnaire_screen.dart`

### UI Layout

#### Overall Structure
```
┌─────────────────────────────────────┐
│         App Bar                     │ ← Progress: "Question 3 of 8"
├─────────────────────────────────────┤
│                                     │
│                                     │
│                                     │
│         [Centered Content]          │
│                                     │
│  ┌─────────────────────────────┐   │
│  │                             │   │
│  │  What is your email? *      │   │ ← Question text
│  │                             │   │
│  │  ┌───────────────────────┐  │   │
│  │  │ Enter email...        │  │   │ ← Input widget
│  │  └───────────────────────┘  │   │
│  │                             │   │
│  │            [Next ➜]         │   │ ← Submit button
│  │                             │   │
│  └─────────────────────────────┘   │
│                                     │
│                                     │
│  [Previous]                         │ ← Optional: Back to prev question
│                                     │
└─────────────────────────────────────┘
```

### UI Components

#### 1. **App Bar**
- **Title:** Section progress
  - Format: "Section X of Y: [Section Title]"
  - Example: "Section 2 of 3: Work Experience"

- **Subtitle:** Question progress
  - Format: "Question X of Y"
  - Example: "Question 3 of 8"

- **Leading:** Back button
  - Action: Navigate to Review Page (if section has responses) or Welcome Page
  - Confirmation dialog: "Exit questionnaire?"

- **Actions:**
  - Linear progress indicator in app bar
  - Optional menu (save draft, exit)

#### 2. **Question Input Card** (Centered, Full Focus)

**Widget:** `QuestionInputCard`

**Content:**
- Question number indicator (optional): "3 / 8"
- Question text (large, bold, readable)
- Required indicator (*) if `question.required`
- Input widget (dynamically rendered based on `question.inputType`)
  - Uses `QuestionInput` component
  - Pre-populated if editing existing answer
- Submit button:
  - Text: "Next" (more questions) | "Complete Section" (last question) | "Update" (editing)
  - Full width or prominent placement
  - Enabled only when valid input provided

**Visual Design:**
- Centered card with generous padding
- Clean, minimalist aesthetic
- Primary color accent for active state
- Fade-in animation on question change

**Visual Example:**
```
┌─────────────────────────────────────────┐
│                                         │
│               3 / 8                     │
│                                         │
│  What is your email address? *          │
│                                         │
│  ┌───────────────────────────────────┐  │
│  │ john@example.com                  │  │
│  └───────────────────────────────────┘  │
│                                         │
│  ┌───────────────────────────────────┐  │
│  │             Next ➜                │  │
│  └───────────────────────────────────┘  │
│                                         │
└─────────────────────────────────────────┘
```

#### 3. **Navigation Helper** (Optional)

**Bottom of screen:**
- "Previous" text button (if not first question)
- Tapping: Go back to previous question
- Keep minimal to avoid distraction

### Interaction Flow

#### User Journey (New Questionnaire)

1. **Screen loads**
   - Provider loads assignment data
   - Navigation state initializes to current question
   - Response state loads existing answers (if any)
   - Render current question in centered card

2. **User sees:**
   - Clean screen with only current question
   - Input widget matching question type
   - Progress indicator: "Question 1 of 8"
   - Empty input (or pre-filled if editing)

3. **User provides answer and taps "Next"**
   - Validate input
   - Save response to `responseProvider`
   - Navigation increments to next question
   - Smooth transition animation
   - New question appears

4. **Repeat** for all questions in section

5. **Last question of section answered**
   - Save response
   - Mark section as completed
   - Navigate to **Review Page** (Page 3)

6. **User reviews section** (on Review Page)
   - See all Q&A pairs for completed section
   - Option to edit any answer
   - Tap "Continue" to proceed

7. **Next section** (or completion)
   - If more sections: Return to Questionnaire Page with next section's first question
   - If all sections done: Navigate to final completion screen

#### User Journey (Editing from Review Page)

1. **User taps "Edit" on answer in Review Page**
   - Navigate to Questionnaire Page at that specific question
   - Input pre-populated with existing answer
   - Submit button text: "Update"

2. **User modifies answer and taps "Update"**
   - Response updated in `responseProvider`
   - Navigate back to Review Page
   - Updated answer visible immediately

### State Dependencies

**Providers:**
- `questionnaireProvider(channelId, assignmentId)` - Assignment data
- `questionnaireResponseProvider(assignmentId)` - Response storage
- `questionnaireNavigationProvider(assignmentId)` - Current position

**Computed Values:**
- **Current question:** `assignment.visibleSections[sectionIndex].sortedQuestions[questionIndex]`
- **Total sections:** `assignment.visibleSections.length`
- **Total questions in section:** `currentSection.questions.length`
- **Completed sections:** Sections where all questions have responses
- **Progress percentage:** `(answeredQuestions / totalQuestions) * 100`

### Business Logic

#### Answer Submission Handler

```dart
void _handleSubmitAnswer(dynamic value) {
  final currentQuestion = _getCurrentQuestion();

  // Validate
  if (!_validateAnswer(value, currentQuestion)) {
    _showValidationError();
    return;
  }

  // Save response
  ref.read(questionnaireResponseProvider(assignmentId).notifier)
    .answerQuestion(
      sectionKey: currentSection.sectionKey,
      questionKey: currentQuestion.questionKey,
      value: value,
    );

  // Check if section complete
  if (_isLastQuestionInSection()) {
    if (_isLastSection()) {
      _handleQuestionnaireComplete();
    } else {
      _handleSectionComplete();
    }
  } else {
    // Move to next question
    _navigateNext();
  }
}
```

#### Navigation Logic

```dart
void _navigateNext() {
  final nav = ref.read(questionnaireNavigationProvider(assignmentId).notifier);
  final totalQuestions = currentSection.questions.length;
  final totalSections = assignment.visibleSections.length;

  nav.nextQuestion(
    totalQuestionsInSection: totalQuestions,
    totalSections: totalSections,
  );

  // Auto-scroll to new question
  _scrollToCurrentQuestion();
}

void _navigatePrevious() {
  final nav = ref.read(questionnaireNavigationProvider(assignmentId).notifier);
  nav.previousQuestion();
  _scrollToCurrentQuestion();
}
```

### Navigation

**Entry Points:**
- From welcome page (new or continue)
- From welcome page (specific section tap)
- Route: `/channels/:channelId/questionnaire/:assignmentId/questions`
  - Optional query params: `?sectionIndex=X&questionIndex=Y`

**Exit Points:**
- Back button → Review Page (if section has responses) or Welcome page
- Section complete → Review Page (Page 3)

---

## Page 3: Review Page

### Purpose
Display all completed sections with Q&A pairs, allow editing, and provide continuation to next section or completion.

### File Location
`lib/features/questionnaire/presentation/screens/questionnaire_review_screen.dart`

### UI Layout

#### Overall Structure
```
┌─────────────────────────────────────┐
│         App Bar                     │ ← "Review Answers"
├─────────────────────────────────────┤
│                                     │
│  [Scrollable Content]               │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Section 1: Personal Info    │   │ ← Section header
│  │ ✓ Completed                 │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Q: What is your name?       │   │ ← Answer cards
│  │ A: John Doe         [Edit]  │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Q: Email address?           │   │
│  │ A: john@ex.com      [Edit]  │   │
│  └─────────────────────────────┘   │
│                                     │
│  ┌─────────────────────────────┐   │
│  │ Section 2: Work Experience  │   │ ← Next section (if exists)
│  │ Not started                 │   │
│  └─────────────────────────────┘   │
│                                     │
├─────────────────────────────────────┤
│  [Continue to Next Section]         │ ← Fixed bottom button
└─────────────────────────────────────┘
```

### UI Components

#### 1. **App Bar**
- **Title:** "Review Your Answers"
- **Subtitle:** Section name or overall progress
- **Leading:** Back button
  - Returns to Welcome Page
- **Actions:** Optional menu

#### 2. **Completed Sections Display**

**For each completed section:**

**Section Header Card:**
- **Widget:** `SectionReviewCard` (header only)
- **Content:**
  - Checkmark icon
  - Section title
  - "X questions answered"
- **Visual:** Accent color background, distinct from Q&A cards

**Answer Cards:**
- **Widget:** `QuestionAnswerCard`
- **Content:**
  - Question text (prefix "Q:")
  - Answer value (prefix "A:")
  - Edit button (icon or text)
- **Layout:** Stacked vertically under section header
- **Action:** Tap Edit → Navigate to Questionnaire Page with that question

**Visual Example:**
```
┌─────────────────────────────────────────┐
│ ✓ Section 1: Personal Information       │
│   5 questions answered                  │
└─────────────────────────────────────────┘

┌───────────────────────────────────────┐
│ Q: What is your full name?            │
│ A: John Doe                   [Edit]  │
└───────────────────────────────────────┘

┌───────────────────────────────────────┐
│ Q: What is your email address?        │
│ A: john@example.com           [Edit]  │
└───────────────────────────────────────┘

┌───────────────────────────────────────┐
│ Q: What is your phone number?         │
│ A: +1 234-567-8900            [Edit]  │
└───────────────────────────────────────┘
```

#### 3. **Upcoming Sections Display**

**For incomplete sections:**

**Section Preview Card:**
- **Widget:** Similar to `SectionListCard` from Welcome Page
- **Content:**
  - Section title
  - "Not started" or "X of Y answered"
  - No edit buttons (not yet completed)
- **Visual:** Muted colors, lower emphasis

**Visual Example:**
```
┌─────────────────────────────────────────┐
│ ⭕ Section 2: Work Experience            │
│   Not started                           │
└─────────────────────────────────────────┘
```

#### 4. **Bottom Action Button**

**Fixed at bottom:**
- **Text:**
  - "Continue to Section X" (if more sections)
  - "Complete Questionnaire" (if all sections done)
- **Action:**
  - Navigate to Questionnaire Page (next section's first question)
  - Or navigate to final completion screen
- **Style:** Primary button, full width, elevated

### Interaction Flow

#### After Section Completion

1. **Arrive from Questionnaire Page**
   - User just completed last question of section
   - Navigate to Review Page automatically

2. **Display completed sections**
   - Show all sections completed so far
   - Each with full Q&A list
   - Edit buttons available

3. **User reviews answers**
   - Scroll through all Q&A pairs
   - Optionally tap Edit on any answer
   - Redirected to Questionnaire Page for editing

4. **User taps "Continue"**
   - If more sections: Navigate to Questionnaire Page (next section start)
   - If all done: Navigate to completion screen

#### Editing from Review Page

1. **User taps Edit on an answer**
   - Store "return to review" flag in navigation state
   - Navigate to Questionnaire Page
   - Load specific question
   - Pre-populate answer

2. **User updates answer**
   - Tap "Update" button
   - Save to response provider
   - Navigate back to Review Page
   - Scroll to edited section

### State Dependencies

**Providers:**
- `questionnaireProvider(channelId, assignmentId)` - Assignment data
- `questionnaireResponseProvider(assignmentId)` - All responses
- `questionnaireNavigationProvider(assignmentId)` - Track editing context

**Computed Values:**
- **Completed sections:** Sections with all required questions answered
- **Section Q&A pairs:** Map responses to questions for display
- **Next section:** First incomplete section or null if all done

### Navigation

**Entry Points:**
- From Questionnaire Page after section completion
- From Welcome Page "Review" button (if partial completion exists)
- Route: `/channels/:channelId/questionnaire/:assignmentId/review`

**Exit Points:**
- Back button → Welcome Page
- Continue button → Questionnaire Page (next section) or Completion screen
- Edit button → Questionnaire Page (specific question)

---

## Navigation Flow

### Route Structure (3-Page Flow)

```
/channels/:channelId/questionnaire/:assignmentId/welcome
  ↓ (Start button)
/channels/:channelId/questionnaire/:assignmentId/questions?section=0&question=0
  ↓ (Answer questions, section complete)
/channels/:channelId/questionnaire/:assignmentId/review
  ↓ (Review answers, Continue button)
/channels/:channelId/questionnaire/:assignmentId/questions?section=1&question=0
  ↓ (Next section questions, section complete)
/channels/:channelId/questionnaire/:assignmentId/review
  ↓ (Continue - all sections done)
/channels/:channelId/questionnaire/:assignmentId/complete
  ↓ (Done)
/channels/:channelId
```

**Navigation Patterns:**
- **Welcome → Questions:** Start new or continue from specific section
- **Questions → Review:** After completing last question in section
- **Review → Questions:** Edit answer or continue to next section
- **Review → Complete:** When all sections finished
- **Back from Questions:** Goes to Review (if responses exist) or Welcome

### Route Definitions

**File:** `lib/shared/routing/route_names.dart` (extend)

```dart
class RouteNames {
  // ... existing routes ...

  static const questionnaireWelcome = '/channels/:channelId/questionnaire/:assignmentId/welcome';
  static const questionnaireQuestions = '/channels/:channelId/questionnaire/:assignmentId/questions';
  static const questionnaireReview = '/channels/:channelId/questionnaire/:assignmentId/review';
  static const questionnaireComplete = '/channels/:channelId/questionnaire/:assignmentId/complete';

  // Helper to build routes
  static String buildQuestionnaireWelcome(String channelId, String assignmentId) {
    return '/channels/$channelId/questionnaire/$assignmentId/welcome';
  }

  static String buildQuestionnaireQuestions(
    String channelId,
    String assignmentId, {
    int? sectionIndex,
    int? questionIndex,
  }) {
    var route = '/channels/$channelId/questionnaire/$assignmentId/questions';
    if (sectionIndex != null && questionIndex != null) {
      route += '?section=$sectionIndex&question=$questionIndex';
    }
    return route;
  }

  static String buildQuestionnaireReview(String channelId, String assignmentId) {
    return '/channels/$channelId/questionnaire/$assignmentId/review';
  }
}
```

**File:** `lib/shared/routing/app_router.dart` (extend)

```dart
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // ... existing routes ...

    // Questionnaire welcome
    if (settings.name != null &&
        settings.name!.contains('/questionnaire/') &&
        settings.name!.endsWith('/welcome')) {
      final parts = settings.name!.split('/');
      final channelId = parts[2];
      final assignmentId = parts[4];

      return MaterialPageRoute(
        builder: (_) => QuestionnaireWelcomeScreen(
          channelId: channelId,
          assignmentId: assignmentId,
        ),
        settings: settings,
      );
    }

    // Questionnaire questions
    if (settings.name != null &&
        settings.name!.contains('/questionnaire/') &&
        settings.name!.contains('/questions')) {
      final uri = Uri.parse(settings.name!);
      final parts = uri.path.split('/');
      final channelId = parts[2];
      final assignmentId = parts[4];
      final sectionIndex = int.tryParse(uri.queryParameters['section'] ?? '0') ?? 0;
      final questionIndex = int.tryParse(uri.queryParameters['question'] ?? '0') ?? 0;

      return MaterialPageRoute(
        builder: (_) => QuestionnaireScreen(
          channelId: channelId,
          assignmentId: assignmentId,
          initialSectionIndex: sectionIndex,
          initialQuestionIndex: questionIndex,
        ),
        settings: settings,
      );
    }

    // ... rest of routes ...
  }
}
```

### Navigation Guards

#### Exit Confirmation

When user taps back button with unsaved responses:

```dart
Future<bool> _onWillPop() async {
  final hasResponses = ref.read(questionnaireResponseProvider(assignmentId))
    .responses.isNotEmpty;

  if (!hasResponses) {
    return true; // Allow back
  }

  final shouldExit = await showDialog<bool>(
    context: context,
    builder: (context) => ConfirmationDialog(
      title: 'Exit Questionnaire?',
      message: 'Your progress will be saved, but you will return to the previous screen.',
      confirmText: 'Exit',
      cancelText: 'Stay',
    ),
  );

  return shouldExit ?? false;
}
```

---

## Response Storage Strategy

### Phase 4: Client-Side Only (Current Phase)

**Storage Location:** Riverpod state (in-memory)
**Persistence:** None (data lost on app close/refresh)
**Purpose:** Build UX and test flow without backend dependency

#### Data Models

**File:** `lib/features/questionnaire/data/models/response/question_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_response.freezed.dart';
part 'question_response.g.dart';

@freezed
class QuestionResponse with _$QuestionResponse {
  const factory QuestionResponse({
    required String questionKey,
    required String sectionKey,
    required dynamic value, // String, int, List<String>, etc.
    required DateTime answeredAt,
  }) = _QuestionResponse;

  factory QuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionResponseFromJson(json);
}

extension QuestionResponseExtension on QuestionResponse {
  /// Get value as string for display
  String get valueAsString {
    if (value is List) {
      return (value as List).join(', ');
    }
    return value.toString();
  }

  /// Get value as specific type
  T? getValueAs<T>() {
    if (value is T) return value as T;
    return null;
  }
}
```

**File:** `lib/features/questionnaire/data/models/response/section_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'question_response.dart';

part 'section_response.freezed.dart';
part 'section_response.g.dart';

@freezed
class SectionResponse with _$SectionResponse {
  const factory SectionResponse({
    required String sectionKey,
    required Map<String, QuestionResponse> questionResponses,
    DateTime? completedAt,
  }) = _SectionResponse;

  factory SectionResponse.fromJson(Map<String, dynamic> json) =>
      _$SectionResponseFromJson(json);
}

extension SectionResponseExtension on SectionResponse {
  /// Check if section is completed
  bool get isCompleted => completedAt != null;

  /// Get response by question key
  QuestionResponse? getResponseByQuestionKey(String questionKey) {
    return questionResponses[questionKey];
  }

  /// Get response by question ID (needs question lookup)
  QuestionResponse? getResponseByQuestionId(String questionId) {
    // TODO: Implement lookup logic
    return null;
  }

  /// Get completion percentage
  double getCompletionPercentage(int totalQuestions) {
    if (totalQuestions == 0) return 0;
    return (questionResponses.length / totalQuestions) * 100;
  }
}
```

**File:** `lib/features/questionnaire/data/models/response/questionnaire_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'section_response.dart';

part 'questionnaire_response.freezed.dart';
part 'questionnaire_response.g.dart';

@freezed
class QuestionnaireResponseData with _$QuestionnaireResponseData {
  const factory QuestionnaireResponseData({
    required String assignmentId,
    required String channelId,
    required Map<String, SectionResponse> sectionResponses,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _QuestionnaireResponseData;

  factory QuestionnaireResponseData.fromJson(Map<String, dynamic> json) =>
      _$QuestionnaireResponseDataFromJson(json);
}

extension QuestionnaireResponseDataExtension on QuestionnaireResponseData {
  /// Check if questionnaire is completed
  bool get isCompleted => completedAt != null;

  /// Get overall completion percentage
  double getOverallCompletion(int totalQuestions) {
    if (totalQuestions == 0) return 0;
    final totalAnswered = sectionResponses.values
        .fold<int>(0, (sum, section) => sum + section.questionResponses.length);
    return (totalAnswered / totalQuestions) * 100;
  }

  /// Get all responses flattened
  Map<String, dynamic> get allResponses {
    final Map<String, dynamic> flattened = {};
    for (final section in sectionResponses.values) {
      for (final response in section.questionResponses.values) {
        flattened[response.questionKey] = response.value;
      }
    }
    return flattened;
  }
}
```

### Future Phase: Backend Persistence

**Planned for Phase 5:**
- Auto-save responses to backend API
- Draft submission API endpoint
- Final submission API endpoint
- Resume from saved draft
- Conflict resolution (local vs server state)

**API Endpoints (Future):**
- `POST /channels/:channelId/questionnaires/:assignmentId/responses` - Save draft
- `PUT /channels/:channelId/questionnaires/:assignmentId/responses/:responseId` - Update
- `POST /channels/:channelId/questionnaires/:assignmentId/submit` - Final submission
- `GET /channels/:channelId/questionnaires/:assignmentId/responses` - Load draft

---

## Widget Reuse Strategy

### Existing Widgets to Reuse

#### 1. **QuestionInput** ✅
**File:** `lib/features/questionnaire/presentation/widgets/question_input/question_input.dart`

**Usage:**
- Render input based on question type
- Handle value changes
- Submit answers

**Minor updates needed:**
- Import path: Fix enum import to use correct `QuestionInputType` from `data/models/common/enums.dart`
- Switch cases: Update enum cases to match new enum names

**Example:**
```dart
QuestionInput(
  question: currentQuestion,
  currentValue: existingResponse?.value,
  onChanged: (value) => _updateDraftValue(value),
  onSubmit: () => _submitAnswer(),
)
```

#### 2. **BrandingHeader** ✅
**File:** `lib/features/questionnaire/presentation/widgets/branding_header.dart`

**Usage:**
- Display organization branding on welcome page
- Optional customization

**No changes needed** (assumed - need to verify widget exists)

#### 3. **ProgressIndicator** ✅
**File:** `lib/features/questionnaire/presentation/widgets/progress_indicator.dart`

**Usage:**
- Show overall progress in app bar
- Section progress on welcome page

**No changes needed** (assumed - need to verify widget exists)

#### 4. **ResponsiveBuilder** ✅
**File:** `lib/core/widgets/responsive_builder.dart`

**Usage:**
- Create responsive layouts for mobile/tablet/desktop
- Already exists in core widgets

### New Widgets to Create

#### 1. **SectionListCard** ��
**File:** `lib/features/questionnaire/presentation/widgets/section_list_card.dart`

**Purpose:** Display section summary on welcome page

**Props:**
```dart
class SectionListCard extends StatelessWidget {
  final Section section;
  final int answeredCount;
  final int totalQuestions;
  final bool isCompleted;
  final VoidCallback onTap;

  // Computed
  double get progress => totalQuestions == 0 ? 0 : (answeredCount / totalQuestions);

  IconData get statusIcon {
    if (isCompleted) return Icons.check_circle;
    if (answeredCount > 0) return Icons.edit;
    return Icons.circle_outlined;
  }

  Color get statusColor {
    if (isCompleted) return Colors.green;
    if (answeredCount > 0) return Colors.blue;
    return Colors.grey;
  }
}
```

**Visual Design:**
- Card with elevation
- Icon + title + description
- Progress bar
- Status text
- Tap ripple effect

#### 2. **QuestionInputCard** 🆕
**File:** `lib/features/questionnaire/presentation/widgets/question_input_card.dart`

**Purpose:** Display current question with input and submit button (Questionnaire Page)

**Props:**
```dart
class QuestionInputCard extends StatelessWidget {
  final Question question;
  final dynamic currentValue;
  final ValueChanged<dynamic>? onChanged;
  final VoidCallback? onSubmit;
  final bool isEditing;
  final String submitButtonText; // "Next", "Update", "Complete Section"
}
```

**Visual Design:**
- Elevated card with primary color accent
- Question text (bold, larger font)
- Required indicator (*)
- Embedded QuestionInput widget
- Submit button (full width or aligned right)
- Fade-in animation on appearance
- Centered vertically on screen

#### 3. **QuestionAnswerCard** 🆕
**File:** `lib/features/questionnaire/presentation/widgets/question_answer_card.dart`

**Purpose:** Display answered question with edit capability (Review Page)

**Props:**
```dart
class QuestionAnswerCard extends StatelessWidget {
  final String questionText;
  final String answerText;
  final VoidCallback? onEdit;
}
```

**Visual Design:**
- Standard card elevation
- Question label ("Q:") + text
- Answer label ("A:") + value
- Edit button (icon or text)
- Subtle divider between Q and A

#### 4. **SectionReviewCard** 🆕
**File:** `lib/features/questionnaire/presentation/widgets/section_review_card.dart`

**Purpose:** Section header for Review Page

**Props:**
```dart
class SectionReviewCard extends StatelessWidget {
  final Section section;
  final int questionCount;
}
```

**Visual Design:**
- Checkmark icon + section title
- "X questions answered" subtitle
- Accent color background
- Distinct from QuestionAnswerCard styling
- Acts as header above QuestionAnswerCard list

**Props:**
```dart
class QuestionnaireAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final int currentQuestion;
  final int totalQuestions;
  final double progressPercentage;
  final VoidCallback? onBack;
}
```

**Visual Design:**
- Title + subtitle (question count)
- Linear progress indicator below title
- Circular progress icon
- Back button with confirmation

---

## Implementation Checklist

### Phase 4.1: Data Models & Providers

- [ ] **Response Models**
  - [ ] Create `question_response.dart` with Freezed
  - [ ] Create `section_response.dart` with Freezed
  - [ ] Create `questionnaire_response.dart` with Freezed
  - [ ] Run code generation: `flutter pub run build_runner build`

- [ ] **Riverpod Providers**
  - [ ] Create `questionnaire_provider.dart` (assignment loading)
  - [ ] Create `questionnaire_response_provider.dart` (response state)
  - [ ] Create `questionnaire_navigation_provider.dart` (navigation state)
  - [ ] Run code generation for Riverpod

- [ ] **Service Integration**
  - [ ] Add service provider in `questionnaire_provider.dart`
  - [ ] Test provider integration with existing `QuestionnaireService`

### Phase 4.2: New Widgets

- [ ] **QuestionInputCard** (Questionnaire Page)
  - [ ] Create `question_input_card.dart`
  - [ ] Implement centered card layout
  - [ ] Embed QuestionInput component
  - [ ] Add submit button with dynamic text ("Next" / "Complete Section" / "Update")
  - [ ] Add fade-in animation
  - [ ] Center vertically on screen

- [ ] **QuestionAnswerCard** (Review Page)
  - [ ] Create `question_answer_card.dart`
  - [ ] Implement Q&A display layout (Q: / A: labels)
  - [ ] Add edit button (icon or text)
  - [ ] Style with appropriate spacing
  - [ ] Support multi-select display (comma-separated)

- [ ] **SectionListCard** (Welcome Page)
  - [ ] Create `section_list_card.dart`
  - [ ] Implement layout with status icon
  - [ ] Add progress indicator
  - [ ] Add tap handling
  - [ ] Show question count

- [ ] **SectionReviewCard** (Review Page)
  - [ ] Create `section_review_card.dart`
  - [ ] Implement section header for review page
  - [ ] Checkmark + title + question count
  - [ ] Distinct background color
  - [ ] Used as header above QuestionAnswerCard list

### Phase 4.3: Update Existing Widgets

- [ ] **QuestionInput**
  - [ ] Fix enum import to use `QuestionInputType`
  - [ ] Update switch cases
  - [ ] Test all input types

### Phase 4.4: Welcome Screen

- [ ] **Create Screen**
  - [ ] Create `questionnaire_welcome_screen.dart`
  - [ ] Implement scaffold structure
  - [ ] Add app bar

- [ ] **Header Section**
  - [ ] Add welcome message card
  - [ ] Display custom instructions
  - [ ] Show due date indicator

- [ ] **Section List**
  - [ ] Render section cards with progress
  - [ ] Calculate completion percentages
  - [ ] Handle section tap navigation

- [ ] **Bottom Button**
  - [ ] Add "Start/Continue" button
  - [ ] Implement navigation logic

- [ ] **State Integration**
  - [ ] Connect to `questionnaireProvider`
  - [ ] Connect to `questionnaireResponseProvider`
  - [ ] Handle loading/error states

### Phase 4.5: Questionnaire Screen (Clean Single-Question)

- [ ] **Create Screen**
  - [ ] Create `questionnaire_screen.dart`
  - [ ] Implement scaffold structure
  - [ ] Add app bar with progress

- [ ] **Single Question Display**
  - [ ] Render QuestionInputCard centered on screen
  - [ ] Handle question transitions with fade animation
  - [ ] Pre-populate if editing existing answer

- [ ] **Business Logic**
  - [ ] Implement answer submission handler
  - [ ] Add validation logic
  - [ ] Handle next question navigation
  - [ ] Handle previous question (optional back button)
  - [ ] Detect last question in section

- [ ] **Section Completion**
  - [ ] Navigate to Review Page after last question
  - [ ] Mark section as completed in provider
  - [ ] Pass completed section info to Review Page

- [ ] **State Integration**
  - [ ] Connect to all 3 providers
  - [ ] Handle state updates
  - [ ] Manage loading/error states

### Phase 4.6: Review Screen

- [ ] **Create Screen**
  - [ ] Create `questionnaire_review_screen.dart`
  - [ ] Implement scaffold structure
  - [ ] Add app bar

- [ ] **Completed Sections Display**
  - [ ] Render SectionReviewCard headers
  - [ ] List QuestionAnswerCard widgets under each section
  - [ ] Group by section

- [ ] **Upcoming Sections Preview**
  - [ ] Show incomplete sections (optional)
  - [ ] Display "Not started" status

- [ ] **Bottom Action Button**
  - [ ] Add "Continue to Section X" button
  - [ ] Or "Complete Questionnaire" if all done
  - [ ] Handle navigation based on completion state

- [ ] **Edit Functionality**
  - [ ] Handle Edit button tap
  - [ ] Navigate to Questionnaire Page with specific question
  - [ ] Set return-to-review flag

- [ ] **State Integration**
  - [ ] Load completed sections from responseProvider
  - [ ] Map responses to questions for display
  - [ ] Calculate next section to navigate to

### Phase 4.7: Navigation & Routing

- [ ] **Route Definitions**
  - [ ] Add routes to `route_names.dart`
  - [ ] Add helper methods for route building

- [ ] **App Router**
  - [ ] Add questionnaire routes to `app_router.dart`
  - [ ] Implement parameter parsing
  - [ ] Handle query parameters

- [ ] **Navigation Guards**
  - [ ] Implement exit confirmation dialog
  - [ ] Add WillPopScope to screens
  - [ ] Handle unsaved state warnings

### Phase 4.8: Testing & Polish

- [ ] **Unit Tests**
  - [ ] Test response models
  - [ ] Test provider logic
  - [ ] Test navigation logic

- [ ] **Widget Tests**
  - [ ] Test welcome screen
  - [ ] Test questionnaire screen
  - [ ] Test new widgets

- [ ] **Integration Tests**
  - [ ] Test full questionnaire flow
  - [ ] Test editing functionality
  - [ ] Test navigation between screens

- [ ] **UI/UX Polish**
  - [ ] Add animations
  - [ ] Test responsive layouts
  - [ ] Verify accessibility
  - [ ] Add haptic feedback
  - [ ] Test on multiple screen sizes

### Phase 4.9: Documentation

- [ ] **Code Documentation**
  - [ ] Add dartdoc comments to providers
  - [ ] Document widget APIs
  - [ ] Add usage examples

- [ ] **Update README**
  - [ ] Document new feature
  - [ ] Add screenshots
  - [ ] Update architecture diagram

---

## Technical Specifications

### Dependencies

**Already in project:**
- `flutter_riverpod: ^2.x` - State management
- `riverpod_annotation: ^2.x` - Codegen for providers
- `freezed: ^2.x` - Immutable models
- `json_serializable: ^6.x` - JSON serialization

**No new dependencies required**

### Code Generation Commands

After creating/modifying models and providers:

```bash
# Generate Freezed and Riverpod code
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode during development
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Performance Considerations

1. **Lazy Loading:** Use `AsyncValue` for assignment loading
2. **Memoization:** Leverage Riverpod's built-in memoization
3. **Scroll Performance:** Use ListView.builder for long Q&A lists
4. **State Updates:** Minimize rebuilds with proper provider scoping
5. **Animation:** Use `AnimatedBuilder` for smooth transitions

### Accessibility

1. **Semantic Labels:** Add labels to all interactive elements
2. **Focus Management:** Proper tab order and focus handling
3. **Screen Reader:** Test with TalkBack/VoiceOver
4. **Contrast:** Ensure text meets WCAG AA standards
5. **Touch Targets:** Minimum 48x48dp for buttons

### Responsive Design

**Breakpoints (from existing code):**
- Mobile: < 600dp
- Tablet: 600-1024dp
- Desktop: > 1024dp

**Adaptations:**
- Mobile: Single column, full-width cards
- Tablet: Wider cards with padding, side-by-side layout for sections
- Desktop: Max width container, multi-column section list

---

## Authentication & Authorization

### Overview

All questionnaire pages require **authenticated sessions**. The app uses JWT-based authentication with automatic token refresh and secure storage.

### Authentication Architecture

#### **Auth Provider** (`authNotifierProvider`)
**File:** `lib/features/auth/presentation/providers/auth_provider.dart`

**State Management:**
- Uses Riverpod with AsyncValue for auth state
- States: `AuthenticatedState`, `UnauthenticatedState`, `Loading`, `Error`
- Provides convenience providers: `isAuthenticatedProvider`, `currentUserProvider`

**Key Features:**
```dart
// Check authentication status
final isAuthenticated = ref.watch(isAuthenticatedProvider);

// Get current user
final user = ref.watch(currentUserProvider);

// Auth state
final authState = ref.watch(authNotifierProvider);
```

#### **Auth Wrapper** (`main.dart`)
**Entry Point:** All app navigation starts through `AuthWrapper`

**Flow:**
```dart
AuthWrapper
├─ Loading → SplashScreen
├─ Error → LoginScreen (with error message)
├─ AuthenticatedState → Navigate to home (ChannelListScreen)
└─ UnauthenticatedState → LoginScreen
```

**Behavior:**
- On app launch: Checks stored JWT tokens
- If valid token exists: Auto-login to home screen
- If no token/expired: Show login screen
- Watches auth state and auto-navigates on changes

#### **JWT Token Management** (`DioClient`)
**File:** `lib/core/network/dio_client.dart`

**Automatic Token Attachment:**
- `_AuthInterceptor` attaches JWT to all API requests
- Header: `Authorization: Bearer <access_token>`
- Skips auth endpoints: `/auth/login`, `/auth/refresh`

**Automatic Token Refresh:**
```dart
// On 401 response:
1. Extract refresh token from secure storage
2. Call /auth/refresh endpoint
3. Save new access + refresh tokens
4. Retry original request with new token
5. If refresh fails → Clear auth data, redirect to login
```

**Token Storage:**
- Uses `SecureStorageService` (flutter_secure_storage)
- Stores: `accessToken`, `refreshToken`, `user` data
- Encrypted at device level

### Authentication Guards for Questionnaire Pages

#### **Implicit Authentication**

All questionnaire pages are **implicitly protected** because:

1. **Navigation Dependency:**
   - Questionnaire routes are only accessible from authenticated screens
   - Entry point: ChannelListScreen (requires authentication)
   - Cannot navigate to questionnaire routes without being logged in

2. **API-Level Protection:**
   - All questionnaire API calls require JWT token
   - `DioClient` automatically attaches token
   - Backend validates JWT on every request
   - 401 response triggers auto-refresh or logout

3. **Provider Dependency:**
   - Questionnaire providers depend on `dioClientProvider`
   - `dioClientProvider` requires authenticated `SecureStorageService`
   - No token = API calls fail = Empty state

#### **Session Expiration Handling**

**Scenario: User's session expires while completing questionnaire**

**Automatic Handling:**
```
1. User answers question → API call to save response
2. Server returns 401 (expired token)
3. DioClient._AuthInterceptor intercepts
4. Attempts token refresh with refresh token
5a. Success → Retry API call, user continues seamlessly
5b. Failure (refresh token expired) → Trigger logout
```

**On Logout:**
```dart
// From DioClient after failed refresh:
await _storageService.clearAuthData();

// AuthNotifier detects state change:
state = AsyncData(UnauthenticatedState());

// AuthWrapper in main.dart reacts:
AuthWrapper rebuilds → Detects UnauthenticatedState → Shows LoginScreen

// All questionnaire screens unmount automatically
```

**User Experience:**
- **Token refreshable:** Seamless, no interruption
- **Token expired:** Redirect to login, show message "Session expired. Please log in again."
- **After re-login:** Return to questionnaire (if implemented in Phase 5)

#### **Navigation Guards (Optional Enhancement)**

While not currently required, you can add explicit guards:

**Option 1: Route Guard in AppRouter**
```dart
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Check auth before questionnaire routes
    if (settings.name?.contains('/questionnaire/') ?? false) {
      final container = ProviderContainer();
      final isAuthenticated = container.read(isAuthenticatedProvider);

      if (!isAuthenticated) {
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      }
    }
    // ... rest of routing
  }
}
```

**Option 2: Screen-Level Guard**
```dart
class QuestionnaireWelcomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    if (!isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          RouteNames.login,
          (route) => false,
        );
      });
      return const SplashScreen();
    }

    // ... render questionnaire
  }
}
```

**Recommendation:** Keep implicit auth guards (current approach) unless you need:
- Fine-grained role-based access control
- Different auth requirements per page
- Explicit "permission denied" messages

### User Context in Questionnaire

**Accessing Current User:**
```dart
// In questionnaire screens/widgets:
final user = ref.watch(currentUserProvider);

// Use for:
// - Display name in app bar
// - Link responses to user ID
// - Personalized welcome messages
// - Track user-specific progress
```

**User Entity:**
```dart
class UserEntity {
  final String id;
  final String email;
  final String name;
  final String? organizationId;
  // ... other fields
}
```

### Security Considerations

1. **Token Expiration:**
   - Access tokens: Short-lived (typically 15-30 minutes)
   - Refresh tokens: Longer-lived (typically 7-30 days)
   - Auto-refresh prevents frequent re-logins

2. **Secure Storage:**
   - Tokens stored in device keychain (iOS) / KeyStore (Android)
   - Not accessible to other apps
   - Cleared on logout

3. **API Security:**
   - All questionnaire endpoints require valid JWT
   - Backend validates token signature and expiration
   - Role-based access (if user lacks permission → 403)

4. **Session Persistence:**
   - Tokens persist across app restarts
   - User stays logged in until explicit logout or token expiration

### Implementation Checklist

- [x] **Existing Auth Infrastructure**
  - [x] AuthNotifier with AsyncValue states
  - [x] JWT token storage in SecureStorageService
  - [x] DioClient with auto-token attachment
  - [x] Auto token refresh on 401
  - [x] AuthWrapper at app root

- [ ] **Questionnaire-Specific (Optional)**
  - [ ] Add explicit route guards (if needed for roles)
  - [ ] Session expiration snackbar with re-login prompt
  - [ ] Save draft before logout (preserve user progress)
  - [ ] Resume questionnaire after re-login (Phase 5)

---

## Future Enhancements (Phase 5+)

### Backend Integration
- Auto-save draft responses every 30 seconds
- Resume from saved draft on re-entry
- Final submission API call
- Server-side validation

### Advanced Features
- File upload support for `fileUpload` input type
- Date picker for `dateInput`
- Phone number formatting for `phoneInput`
- Email validation for `emailInput`
- Conditional questions (skip logic)
- Question dependencies (show Q2 if Q1 = "Yes")

### UX Improvements
- Keyboard shortcuts (Enter to submit, Esc to cancel)
- Undo/redo functionality
- Voice input for text questions
- Progress auto-save indicator
- Offline support with sync
- Multi-language support

### Analytics
- Track time per question
- Completion rates per section
- Drop-off points
- User engagement metrics

---

## Conclusion

This design specification provides a comprehensive blueprint for implementing a conversational questionnaire flow with two main pages (Welcome and Questionnaire), leveraging existing widgets and Riverpod for state management. The implementation is broken into 8 phases with clear tasks and dependencies.

**Key Design Decisions:**
1. ✅ Reuse existing widgets (ChatBubble, QuestionInput, SectionContainer)
2. ✅ One question at a time for reduced cognitive load
3. ✅ Client-side storage in Phase 4, backend persistence in Phase 5
4. ✅ Riverpod providers for clean separation of concerns
5. ✅ Conversational UX with edit capability

**Next Steps:**
1. Review and approve design specification
2. Begin Phase 4.1: Create response models and providers
3. Implement incrementally following the checklist
4. Test thoroughly at each phase
5. Iterate based on feedback

---

**Document Version:** 1.0
**Last Updated:** 2025-10-09
**Status:** Ready for Implementation
