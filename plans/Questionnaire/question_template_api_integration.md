# SmartConnect API Integration Design - Approach 2: New Models

## Overview
The Questionnaire feature allows questionnaires to be assigned to the channels.

The App provides an interactive experience for:
1. Org Admin / Super Admin to assign questionnaires to specific channels
2. Channel users to interactively fill in the questionnaire
3. Org Admin and Org Users to review the questionnaire responses

Out of scope: This feature will not provide a feature for creating questionnaire templates. It will use existing questionnaire templates.

---

## 🎯 Design Philosophy

**Clean Architecture Principles:**
1. **1:1 Backend Alignment** - Models match backend DTOs exactly
2. **No Mapping Layer** - Direct JSON serialization with backend responses
3. **Future-Proof** - Support all current and future backend features
4. **Type Safety** - Leverage Freezed + json_serializable code generation
5. **Single Source of Truth** - Backend schema drives frontend models

---

## 🏗️ Architecture

### Data Flow:
```
Backend API Response (JSON)
  ↓ (json_serializable deserialization)
New Freezed Models (1:1 with backend DTOs)
  ↓ (direct usage)
Updated Providers
  ↓ (direct usage)
Updated Widgets
```

### No Intermediate Layers:
- ❌ No mapper classes
- ❌ No DTO → Model conversion
- ❌ No data transformation logic
- ✅ Direct JSON → Dart object via code generation

---

## 📁 New File Structure

Create a new feature questionnaire and all feature related files are maintained in this folder.
```
lib/features/questionnaire
├── models/
│   │   ├── assignment/
│   │   │   ├── assignment.dart        # QuestionnaireAssignment
│   │   │   ├── assignment_settings.dart        # AssignmentSettings
│   │   │   └── submission_stats.dart           # SubmissionStats
│   │   ├── template/
│   │   │   ├── template.dart          # QuestionnaireTemplate
│   │   │   ├── section.dart           # TemplateSection
│   │   │   ├── question.dart          # TemplateQuestion
│   │   │   └── validation_rules.dart           # ValidationRules
│   │   ├── branding/
│   │   │   └── branding_config.dart            # Organization branding
│   │   └── common/
│   │       ├── enums.dart                      # All enums (QuestionInputType, etc.)
│   │       └── pagination.dart                 # Pagination metadata
│   │
│   └── legacy/                                 # OLD: To be deprecated
│       ├── questionnaire_config.dart           # Old model
│       ├── question_section.dart               # Old model
│       └── question.dart                       # Old model
│
├── services/
│   ├── questionnaire_service.dart              # NEW: Main service
│   └── legacy/
│       └── questionnaire_config_service_impl.dart  # Old local service
│
├── api/
│   ├── api_client.dart                         # HTTP client (Dio)
│   ├── api_config.dart                         # Configuration
│   └── api_exceptions.dart                     # Error handling
│
└── providers/
    └── questionnaire_provider.dart             # NEW: Updated provider
```

---

## 🔄 Backend to Frontend Model Mapping

### 1. Assignment Models

#### Backend: `AssignmentResponseDto`
```typescript
{
  id: string;
  organizationId: string;
  templateId: string;
  channelId: string;
  assignedBy: string;
  status: 'active' | 'completed' | 'expired' | 'cancelled';
  dueDate?: Date;
  customInstructions?: string;
  customTitle?: string;
  allowPartialSubmissions: boolean;
  allowResponseEditing: boolean;
  maxResponsesPerUser: number;
  assignmentSettings?: AssignmentSettingsDto;
  createdAt: Date;
  updatedAt: Date;
  template?: TemplateDto;
  submissionStats?: SubmissionStatsDto;
}
```

#### Frontend: `TemplateAssignment` (NEW)
```dart
@freezed
class TemplateAssignment with _$TemplateAssignment {
  const factory TemplateAssignment({
    required String id,
    required String organizationId,
    required String templateId,
    required String channelId,
    required String assignedBy,
    required AssignmentStatus status,
    DateTime? dueDate,
    String? customInstructions,
    String? customTitle,
    required bool allowPartialSubmissions,
    required bool allowResponseEditing,
    required int maxResponsesPerUser,
    AssignmentSettings? assignmentSettings,
    required DateTime createdAt,
    required DateTime updatedAt,
    Template? template,
    SubmissionStats? submissionStats,
  }) = _Assignment;

  factory Assignment.fromJson(Map<String, dynamic> json) =>
      _$AssignmentFromJson(json);
}
```

---

### 2. Template Models

#### Backend: `TemplateResponseDto`
```typescript
{
  id: string;
  organizationId: string;
  name: string;
  title: string;
  description?: string;
  status: 'draft' | 'active' | 'archived';
  version: number;
  createdBy: string;
  createdAt: Date;
  updatedAt: Date;
  sections?: SectionResponseDto[];
  sectionsCount?: number;
  questionsCount?: number;
}
```

#### Frontend: `Template` (NEW)
```dart
@freezed
class Template with _$Template {
  const factory Template({
    required String id,
    required String organizationId,
    required String name,
    required String title,
    String? description,
    required TemplateStatus status,
    required int version,
    required String createdBy,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Section>? sections,
    int? sectionsCount,
    int? questionsCount,
  }) = _Template;

  factory Template.fromJson(Map<String, dynamic> json) =>
      _$TemplateFromJson(json);
}
```

---

### 3. Section Models

#### Backend: `SectionResponseDto`
```typescript
{
  id: string;
  templateId: string;
  sectionKey: string;
  title: string;
  description?: string;
  orderIndex: number;
  completionMessage: string;
  createdAt: Date;
  updatedAt: Date;
  questions?: QuestionDto[];
  questionsCount?: number;
}
```

#### Frontend: `Section` (NEW)
```dart
@freezed
class Section with _$Section {
  const factory Section({
    required String id,
    required String templateId,
    required String sectionKey,
    required String title,
    String? description,
    required int orderIndex,
    required String completionMessage,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Question>? questions,
    int? questionsCount,
  }) = _Section;

  factory Section.fromJson(Map<String, dynamic> json) =>
      _$SectionFromJson(json);
}
```

---

### 4. Question Models

#### Backend: `QuestionResponseDto`
```typescript
{
  id: string;
  sectionId: string;
  questionKey: string;
  questionText: string;
  inputType: QuestionInputType;  // enum
  required: boolean;
  orderIndex: number;
  options?: string[];
  validationRules?: ValidationRules;
  placeholder?: string;
  createdAt: Date;
  updatedAt: Date;
}
```

#### Frontend: `Question` (NEW)
```dart
@freezed
class Question with _$Question {
  const factory Question({
    required String id,
    required String sectionId,
    required String questionKey,
    required String questionText,
    required QuestionInputType inputType,
    required bool required,
    required int orderIndex,
    List<String>? options,
    ValidationRules? validationRules,
    String? placeholder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}
```

---

### 5. Enums

#### Backend: `QuestionInputType` (TypeScript)
```typescript
enum QuestionInputType {
  TEXT_INPUT = 'text_input',
  TEXT_AREA = 'text_area',
  NUMBER_INPUT = 'number_input',
  EMAIL_INPUT = 'email_input',
  PHONE_INPUT = 'phone_input',
  DATE_INPUT = 'date_input',
  SINGLE_SELECT = 'single_select',
  MULTI_SELECT = 'multi_select',
  CHECKBOX = 'checkbox',
  RADIO = 'radio',
  FILE_UPLOAD = 'file_upload',
}
```

#### Frontend: `QuestionInputType` (NEW - Exact Match)
```dart
@JsonEnum(fieldRename: FieldRename.snake)
enum QuestionInputType {
  textInput,      // 'text_input'
  textArea,       // 'text_area'
  numberInput,    // 'number_input'
  emailInput,     // 'email_input'
  phoneInput,     // 'phone_input'
  dateInput,      // 'date_input'
  singleSelect,   // 'single_select'
  multiSelect,    // 'multi_select'
  checkbox,       // 'checkbox'
  radio,          // 'radio'
  fileUpload,     // 'file_upload'
}
```

#### Backend: `AssignmentStatus` (TypeScript)
```typescript
enum AssignmentStatus {
  ACTIVE = 'active',
  COMPLETED = 'completed',
  EXPIRED = 'expired',
  CANCELLED = 'cancelled',
}
```

#### Frontend: `AssignmentStatus` (NEW)
```dart
@JsonEnum(fieldRename: FieldRename.snake)
enum AssignmentStatus {
  active,
  completed,
  expired,
  cancelled,
}
```

#### Backend: `TemplateStatus` (TypeScript)
```typescript
enum TemplateStatus {
  DRAFT = 'draft',
  ACTIVE = 'active',
  ARCHIVED = 'archived',
}
```

#### Frontend: `TemplateStatus` (NEW)
```dart
@JsonEnum(fieldRename: FieldRename.snake)
enum TemplateStatus {
  draft,
  active,
  archived,
}
```

---

### 6. Supporting Models

#### ValidationRules (Exact Match)
```dart
@freezed
class ValidationRules with _$ValidationRules {
  const factory ValidationRules({
    int? minLength,
    int? maxLength,
    String? pattern,
    num? minValue,
    num? maxValue,
    List<String>? allowedFileTypes,
    int? maxFileSize,
  }) = _ValidationRules;

  factory ValidationRules.fromJson(Map<String, dynamic> json) =>
      _$ValidationRulesFromJson(json);
}
```

#### AssignmentSettings (Exact Match)
```dart
@freezed
class AssignmentSettings with _$AssignmentSettings {
  const factory AssignmentSettings({
    List<String>? hiddenSections,
    Map<String, bool>? requiredOverrides,
    Map<String, dynamic>? customValidation,
  }) = _AssignmentSettings;

  factory AssignmentSettings.fromJson(Map<String, dynamic> json) =>
      _$AssignmentSettingsFromJson(json);
}
```

#### SubmissionStats (Exact Match)
```dart
@freezed
class SubmissionStats with _$SubmissionStats {
  const factory SubmissionStats({
    required int totalEligibleUsers,
    required int totalSubmissions,
    required int totalInProgress,
    required double completionRate,
    DateTime? lastSubmissionAt,
  }) = _SubmissionStats;

  factory SubmissionStats.fromJson(Map<String, dynamic> json) =>
      _$SubmissionStatsFromJson(json);
}
```

---

## 🛠️ Implementation Files

### 1. Enums File

**Path:** `models/api/common/enums.dart`

```dart
import 'package:json_annotation/json_annotation.dart';

/// Question input types - matches backend QuestionInputType enum
@JsonEnum(fieldRename: FieldRename.snake)
enum QuestionInputType {
  textInput,
  textArea,
  numberInput,
  emailInput,
  phoneInput,
  dateInput,
  singleSelect,
  multiSelect,
  checkbox,
  radio,
  fileUpload,
}

/// Assignment status - matches backend AssignmentStatus enum
@JsonEnum(fieldRename: FieldRename.snake)
enum AssignmentStatus {
  active,
  completed,
  expired,
  cancelled,
}

/// Template status - matches backend TemplateStatus enum
@JsonEnum(fieldRename: FieldRename.snake)
enum TemplateStatus {
  draft,
  active,
  archived,
}

/// Extension methods for QuestionInputType
extension QuestionInputTypeExtension on QuestionInputType {
  /// Check if this input type supports options (select, radio, checkbox)
  bool get supportsOptions {
    return this == QuestionInputType.singleSelect ||
        this == QuestionInputType.multiSelect ||
        this == QuestionInputType.radio ||
        this == QuestionInputType.checkbox;
  }

  /// Get default placeholder text for input type
  String get defaultPlaceholder {
    switch (this) {
      case QuestionInputType.textInput:
        return 'Enter your answer...';
      case QuestionInputType.textArea:
        return 'Enter your detailed response...';
      case QuestionInputType.numberInput:
        return 'Enter a number...';
      case QuestionInputType.emailInput:
        return 'Enter your email...';
      case QuestionInputType.phoneInput:
        return 'Enter your phone number...';
      case QuestionInputType.dateInput:
        return 'Select a date...';
      case QuestionInputType.singleSelect:
        return 'Select an option...';
      case QuestionInputType.multiSelect:
        return 'Select one or more options...';
      case QuestionInputType.checkbox:
        return 'Check all that apply...';
      case QuestionInputType.radio:
        return 'Select one option...';
      case QuestionInputType.fileUpload:
        return 'Upload a file...';
    }
  }
}
```

---

### 2. Question Response Model

**Path:** `models/api/template/question_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import 'validation_rules.dart';

part 'question_response.freezed.dart';
part 'question_response.g.dart';

/// Question response model - matches backend QuestionDto
@freezed
class Question with _$Question {
  const factory Question({
    required String id,
    required String sectionId,
    required String questionKey,
    required String questionText,
    required QuestionInputType inputType,
    @Default(true) bool required,
    required int orderIndex,
    List<String>? options,
    ValidationRules? validationRules,
    String? placeholder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
}

/// Extension methods for Question
extension QuestionExtension on Question {
  /// Get effective placeholder (custom or default)
  String get effectivePlaceholder {
    return placeholder ?? inputType.defaultPlaceholder;
  }

  /// Check if question supports options
  bool get supportsOptions => inputType.supportsOptions;

  /// Validate that options are provided if required
  bool get hasValidOptions {
    if (!supportsOptions) return true;
    return options != null && options!.isNotEmpty;
  }
}
```

---

### 3. Section Response Model

**Path:** `models/api/template/section_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'question_response.dart';

part 'section_response.freezed.dart';
part 'section_response.g.dart';

/// Section response model - matches backend SectionDto
@freezed
class Section with _$Section {
  const factory Section({
    required String id,
    required String templateId,
    required String sectionKey,
    required String title,
    String? description,
    required int orderIndex,
    @Default('Section completed!') String completionMessage,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Question>? questions,
    int? questionsCount,
  }) = _Section;

  factory Section.fromJson(Map<String, dynamic> json) =>
      _$SectionFromJson(json);
}

/// Extension methods for Section
extension SectionExtension on Section {
  /// Get actual question count (from list or metadata)
  int get questionCount => questions?.length ?? questionsCount ?? 0;

  /// Get required questions count
  int get requiredQuestionCount {
    return questions?.where((q) => q.required).length ?? 0;
  }

  /// Find question by key
  Question? getQuestionByKey(String questionKey) {
    return questions?.firstWhere(
      (q) => q.questionKey == questionKey,
      orElse: () => null as Question,
    );
  }

  /// Get sorted questions by order index
  List<Question> get sortedQuestions {
    if (questions == null) return [];
    final list = List<Question>.from(questions!);
    list.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    return list;
  }
}
```

---

### 4. Template Response Model

**Path:** `models/api/template/template_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import 'section_response.dart';

part 'template_response.freezed.dart';
part 'template_response.g.dart';

/// Template response model - matches backend TemplateDto
@freezed
class Template with _$Template {
  const factory Template({
    required String id,
    required String organizationId,
    required String name,
    required String title,
    String? description,
    required TemplateStatus status,
    required int version,
    required String createdBy,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Section>? sections,
    int? sectionsCount,
    int? questionsCount,
  }) = _Template;

  factory Template.fromJson(Map<String, dynamic> json) =>
      _$TemplateFromJson(json);
}

/// Extension methods for Template
extension TemplateExtension on Template {
  /// Get actual section count
  int get sectionCount => sections?.length ?? sectionsCount ?? 0;

  /// Get total questions across all sections
  int get totalQuestionCount {
    if (sections != null) {
      return sections!.fold(0, (sum, section) => sum + section.questionCount);
    }
    return questionsCount ?? 0;
  }

  /// Get sorted sections by order index
  List<Section> get sortedSections {
    if (sections == null) return [];
    final list = List<Section>.from(sections!);
    list.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    return list;
  }

  /// Find section by key
  Section? getSectionByKey(String sectionKey) {
    return sections?.firstWhere(
      (s) => s.sectionKey == sectionKey,
      orElse: () => null as Section,
    );
  }

  /// Check if template is active
  bool get isActive => status == TemplateStatus.active;

  /// Check if template is draft
  bool get isDraft => status == TemplateStatus.draft;
}
```

---

### 5. Assignment Response Model

**Path:** `models/api/assignment/assignment_response.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import '../template/template_response.dart';
import 'assignment_settings.dart';
import 'submission_stats.dart';

part 'assignment_response.freezed.dart';
part 'assignment_response.g.dart';

/// Assignment response model - matches backend TemplateAssignmentDto
@freezed
class TemplateAssignment with _$TemplateAssignment {
  const factory TemplateAssignment({
    required String id,
    required String organizationId,
    required String templateId,
    required String channelId,
    required String assignedBy,
    required AssignmentStatus status,
    DateTime? dueDate,
    String? customInstructions,
    String? customTitle,
    @Default(true) bool allowPartialSubmissions,
    @Default(true) bool allowResponseEditing,
    @Default(1) int maxResponsesPerUser,
    AssignmentSettings? assignmentSettings,
    required DateTime createdAt,
    required DateTime updatedAt,
    Template? template,
    SubmissionStats? submissionStats,
  }) = _TemplateAssignment;

  factory TemplateAssignment.fromJson(Map<String, dynamic> json) =>
      _$TemplateAssignmentFromJson(json);
}

/// Extension methods for TemplateAssignment
extension TemplateAssignmentExtension on TemplateAssignment {
  /// Get effective title (custom or template title)
  String get effectiveTitle {
    return customTitle ?? template?.title ?? 'Questionnaire';
  }

  /// Check if assignment is active
  bool get isActive => status == AssignmentStatus.active;

  /// Check if assignment is overdue
  bool get isOverdue {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!) && status == AssignmentStatus.active;
  }

  /// Get days until due
  int? get daysUntilDue {
    if (dueDate == null) return null;
    return dueDate!.difference(DateTime.now()).inDays;
  }

  /// Check if section is hidden
  bool isSectionHidden(String sectionKey) {
    return assignmentSettings?.hiddenSections?.contains(sectionKey) ?? false;
  }

  /// Get required override for question
  bool? getRequiredOverride(String questionKey) {
    return assignmentSettings?.requiredOverrides?[questionKey];
  }

  /// Get visible sections (excluding hidden)
  List<Section> get visibleSections {
    if (template?.sections == null) return [];
    return template!.sections!
        .where((s) => !isSectionHidden(s.sectionKey))
        .toList();
  }

  /// Get completion percentage
  double get completionPercentage {
    return submissionStats?.completionRate ?? 0.0;
  }
}
```

---

### 6. API Client

**Path:** `api/api_client.dart`

```dart
import 'package:dio/dio.dart';
import 'api_config.dart';
import 'api_exceptions.dart';
import '../models/api/assignment/assignment_response.dart';
import '../models/api/branding/branding_config.dart';

/// HTTP client for SmartConnect backend API
class SmartConnectApiClient {
  final ApiConfig config;
  late final Dio _dio;

  SmartConnectApiClient(this.config) {
    _dio = Dio(BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add auth interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (config.authToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer ${config.authToken}';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        return handler.reject(error);
      },
    ));

    // Add logging in debug mode
    if (config.enableLogging) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
      ));
    }
  }

  /// Get questionnaire assignment with template structure
  Future<TemplateAssignment> getAssignment({
    required String channelId,
    required String assignmentId,
  }) async {
    try {
      final response = await _dio.get(
        '/channels/$channelId/questionnaire-assignments/$assignmentId',
      );
      return TemplateAssignment.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  /// Get branding configuration
  Future<BrandingConfig> getBrandingConfig() async {
    try {
      final response = await _dio.get('/branding');
      return BrandingConfig.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
```

---

### 7. Questionnaire Service

**Path:** `services/questionnaire_service.dart`

```dart
import '../api/api_client.dart';
import '../api/api_config.dart';
import '../api/api_exceptions.dart';
import '../models/api/assignment/assignment_response.dart';
import '../models/api/branding/branding_config.dart';

/// Main questionnaire service - loads from API
class QuestionnaireService {
  final SmartConnectApiClient _apiClient;
  final ApiConfig _config;

  QuestionnaireService({required ApiConfig config})
      : _config = config,
        _apiClient = SmartConnectApiClient(config);

  /// Load questionnaire assignment
  Future<TemplateAssignment> loadAssignment() async {
    try {
      return await _apiClient.getAssignment(
        channelId: _config.channelId,
        assignmentId: _config.assignmentId,
      );
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        message: 'Failed to load questionnaire: $e',
        statusCode: null,
      );
    }
  }

  /// Load branding configuration
  Future<BrandingConfig> loadBrandingConfig() async {
    try {
      return await _apiClient.getBrandingConfig();
    } catch (e) {
      // Return default branding on error
      return const BrandingConfig(
        title: 'SmartConnect',
        subtitle: '',
        logoUrl: '',
        nutritionistName: '',
        primaryColor: '#2196F3',
        secondaryColor: '#4CAF50',
      );
    }
  }

  /// Validate assignment structure
  bool validateAssignment(TemplateAssignment assignment) {
    // Must have template
    if (assignment.template == null) return false;

    final template = assignment.template!;

    // Must have sections
    if (template.sections == null || template.sections!.isEmpty) {
      return false;
    }

    // Each section must have questions
    for (final section in template.sections!) {
      if (section.questions == null || section.questions!.isEmpty) {
        return false;
      }

      // Check for duplicate question keys
      final questionKeys = section.questions!.map((q) => q.questionKey).toSet();
      if (questionKeys.length != section.questions!.length) {
        return false;
      }
    }

    // Check for duplicate section keys
    final sectionKeys = template.sections!.map((s) => s.sectionKey).toSet();
    if (sectionKeys.length != template.sections!.length) {
      return false;
    }

    return true;
  }
}
```

---

### 8. Updated Provider

**Path:** `providers/questionnaire_provider.dart`

```dart
import 'package:flutter/foundation.dart';
import '../services/questionnaire_service.dart';
import '../api/api_config.dart';
import '../models/api/assignment/assignment_response.dart';
import '../models/api/template/section_response.dart';
import '../models/api/template/question_response.dart';

class QuestionnaireProvider extends ChangeNotifier {
  final QuestionnaireService _service;

  TemplateAssignment? _assignment;
  bool _isLoading = false;
  String? _error;

  QuestionnaireProvider({required ApiConfig config})
      : _service = QuestionnaireService(config: config);

  // Getters
  TemplateAssignment? get assignment => _assignment;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String get title => _assignment?.effectiveTitle ?? '';
  List<Section> get sections => _assignment?.visibleSections ?? [];
  int get totalSections => sections.length;
  int get totalQuestions => _assignment?.template?.totalQuestionCount ?? 0;

  /// Load questionnaire from API
  Future<void> loadQuestionnaire() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _assignment = await _service.loadAssignment();

      if (!_service.validateAssignment(_assignment!)) {
        throw Exception('Invalid questionnaire structure');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get section by index
  Section? getSectionAt(int index) {
    if (index < 0 || index >= sections.length) return null;
    return sections[index];
  }

  /// Get section by key
  Section? getSectionByKey(String sectionKey) {
    return _assignment?.template?.getSectionByKey(sectionKey);
  }

  /// Get question by keys
  Question? getQuestion(String sectionKey, String questionKey) {
    final section = getSectionByKey(sectionKey);
    return section?.getQuestionByKey(questionKey);
  }

  /// Check if assignment is overdue
  bool get isOverdue => _assignment?.isOverdue ?? false;

  /// Get days until due
  int? get daysUntilDue => _assignment?.daysUntilDue;

  /// Get completion percentage
  double get completionPercentage => _assignment?.completionPercentage ?? 0.0;
}
```

---

## 📊 Widget Migration Guide

### Old Model Access Pattern:
```dart
// Old way with QuestionnaireConfig
final config = questionnaireProvider.config;
final section = config.sections[0];
final question = section.questions[0];
print(question.questionText);
```

### New Model Access Pattern:
```dart
// New way with TemplateAssignment
final assignment = questionnaireProvider.assignment;
final section = assignment.template?.sections?[0];
final question = section?.questions?[0];
print(question?.questionText);
```

### Key Changes for Widgets:

1. **Null Safety** - More nullable fields, use `?.` and `??` operators
2. **Nested Structure** - Template nested inside Assignment
3. **Rich Metadata** - Access to assignment settings, stats, dates
4. **Input Types** - More enum values (email, phone, date, file)

---

## ✅ Benefits of This Approach

1. **✅ Perfect Backend Sync** - 1:1 model alignment, no data loss
2. **✅ No Mapping Layer** - Direct JSON deserialization
3. **✅ Future-Proof** - Easy to add new backend features
4. **✅ Type Safety** - Freezed + json_serializable code generation
5. **✅ Rich Features** - Assignment metadata, submission stats, settings
6. **✅ Better Input Support** - Email, phone, date, file upload types
7. **✅ Clean Architecture** - Single source of truth
8. **✅ Scalability** - Easy to add templates, submissions, etc.

---

## 📝 Implementation Checklist

### Phase 1: Create New Models (Code Generation)
- [ ] Create `models/api/common/enums.dart`
- [ ] Create `models/api/template/validation_rules.dart`
- [ ] Create `models/api/template/question_response.dart`
- [ ] Create `models/api/template/section_response.dart`
- [ ] Create `models/api/template/template_response.dart`
- [ ] Create `models/api/assignment/assignment_settings.dart`
- [ ] Create `models/api/assignment/submission_stats.dart`
- [ ] Create `models/api/assignment/assignment_response.dart`
- [ ] Run `flutter pub run build_runner build --delete-conflicting-outputs`

### Phase 2: Create API Layer
- [ ] Create `api/api_config.dart`
- [ ] Create `api/api_exceptions.dart`
- [ ] Create `api/api_client.dart`
- [ ] Test API client with real backend

### Phase 3: Create Service Layer
- [ ] Create `services/questionnaire_service.dart`
- [ ] Add validation logic
- [ ] Test service with API

### Phase 4: Update Providers
- [ ] Update `providers/questionnaire_provider.dart` to use new models
- [ ] Add error handling and loading states
- [ ] Test provider state management

### Phase 5: Migrate Widgets
- [ ] Identify all widgets using old models
- [ ] Update widget code to use new models
- [ ] Handle null safety properly
- [ ] Test each widget thoroughly

### Phase 6: Cleanup
- [ ] Move old models to `models/legacy/`
- [ ] Add deprecation warnings
- [ ] Update documentation
- [ ] Remove old service implementation (after full migration)

---

## 🔧 Dependencies

Add to `pubspec.yaml`:
```yaml
dependencies:
  dio: ^5.4.0                     # HTTP client
  freezed_annotation: ^2.4.1      # Freezed models
  json_annotation: ^4.8.1         # JSON serialization

dev_dependencies:
  freezed: ^2.4.6                 # Code generation
  json_serializable: ^6.7.1       # JSON code generation
  build_runner: ^2.4.6            # Build tool
```

Run:
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🚀 Migration Example

### Before (Old Models):
```dart
class QuestionnaireScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuestionnaireProvider>();
    final config = provider.config;

    return ListView.builder(
      itemCount: config.sections.length,
      itemBuilder: (context, index) {
        final section = config.sections[index];
        return SectionCard(
          title: section.title,
          questionCount: section.questions.length,
        );
      },
    );
  }
}
```

### After (New Models):
```dart
class QuestionnaireScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuestionnaireProvider>();
    final assignment = provider.assignment;

    // Show loading state
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Show error state
    if (provider.error != null) {
      return Center(child: Text('Error: ${provider.error}'));
    }

    // Show assignment details
    final sections = assignment?.visibleSections ?? [];

    return Column(
      children: [
        // NEW: Show assignment metadata
        AssignmentHeader(
          title: assignment?.effectiveTitle ?? '',
          dueDate: assignment?.dueDate,
          instructions: assignment?.customInstructions,
          completionRate: assignment?.completionPercentage ?? 0,
        ),

        // Updated: Use new section model
        Expanded(
          child: ListView.builder(
            itemCount: sections.length,
            itemBuilder: (context, index) {
              final section = sections[index];
              return SectionCard(
                title: section.title,
                description: section.description,
                questionCount: section.questionCount,
                orderIndex: section.orderIndex,
              );
            },
          ),
        ),
      ],
    );
  }
}
```

---

## 📌 Key Takeaways

1. **Direct Backend Mapping** - No intermediate transformation
2. **Code Generation** - Freezed + json_serializable handle serialization
3. **Rich Data Model** - Access to all backend features (assignments, stats, settings)
4. **Widget Updates Required** - Must update all widgets to use new models
5. **Better Type Safety** - Compile-time checks for backend changes
6. **Scalable Pattern** - Easy to extend for submissions, templates management, etc.

---

**Last Updated:** October 4, 2025
**Status:** Design Complete - Ready for Implementation
**Estimated Implementation Time:** 3-5 days
