import 'package:freezed_annotation/freezed_annotation.dart';
import '../common/enums.dart';
import 'validation_rules.dart';

part 'question.freezed.dart';
part 'question.g.dart';

/// Question model - matches backend QuestionResponseDto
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
