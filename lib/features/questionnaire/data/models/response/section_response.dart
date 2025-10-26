import 'package:freezed_annotation/freezed_annotation.dart';
import 'question_response.dart';

part 'section_response.freezed.dart';
part 'section_response.g.dart';

/// Represents responses for a complete section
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

  /// Get completion percentage
  double getCompletionPercentage(int totalQuestions) {
    if (totalQuestions == 0) return 0;
    return (questionResponses.length / totalQuestions) * 100;
  }

  /// Get number of answered questions
  int get answeredCount => questionResponses.length;
}
