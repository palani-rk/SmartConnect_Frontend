import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import '../template/template.dart';
import '../template/section.dart';
import 'assignment_settings.dart';
import 'submission_stats.dart';

part 'assignment.freezed.dart';
part 'assignment.g.dart';

/// Assignment model - matches backend AssignmentResponseDto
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
