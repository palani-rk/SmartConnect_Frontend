import 'package:freezed_annotation/freezed_annotation.dart';
import 'section_response.dart';

part 'questionnaire_response.freezed.dart';
part 'questionnaire_response.g.dart';

/// Represents the complete questionnaire response data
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
