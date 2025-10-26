import 'package:freezed_annotation/freezed_annotation.dart';
import 'question.dart';

part 'section.freezed.dart';
part 'section.g.dart';

/// Section model - matches backend SectionResponseDto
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
      orElse: () => throw StateError('Question not found'),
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
