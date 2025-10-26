import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_response.freezed.dart';
part 'question_response.g.dart';

/// Represents a single question response with metadata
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
