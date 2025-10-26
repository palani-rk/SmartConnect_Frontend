import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import 'section.dart';

part 'template.freezed.dart';
part 'template.g.dart';

/// Template model - matches backend TemplateResponseDto
/// Can be returned as full template or simplified (id/name/title only) in assignments
@freezed
class Template with _$Template {
  const factory Template({
    required String id,
    String? organizationId,
    required String name,
    required String title,
    String? description,
    TemplateStatus? status,
    int? version,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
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
      orElse: () => throw StateError('Section not found'),
    );
  }

  /// Check if template is active
  bool get isActive => status == TemplateStatus.active;

  /// Check if template is draft
  bool get isDraft => status == TemplateStatus.draft;
}
