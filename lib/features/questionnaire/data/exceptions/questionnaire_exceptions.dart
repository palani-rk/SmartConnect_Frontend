// Questionnaire-specific exceptions for more granular error handling

class QuestionnaireNotFoundException implements Exception {
  final String message;
  final String? assignmentId;

  const QuestionnaireNotFoundException({
    required this.message,
    this.assignmentId,
  });

  @override
  String toString() => 'QuestionnaireNotFoundException: $message';
}

class QuestionnaireAlreadyCompletedException implements Exception {
  final String message;
  final String assignmentId;

  const QuestionnaireAlreadyCompletedException({
    required this.message,
    required this.assignmentId,
  });

  @override
  String toString() => 'QuestionnaireAlreadyCompletedException: $message';
}

class QuestionnaireExpiredException implements Exception {
  final String message;
  final String assignmentId;
  final DateTime? expirationDate;

  const QuestionnaireExpiredException({
    required this.message,
    required this.assignmentId,
    this.expirationDate,
  });

  @override
  String toString() => 'QuestionnaireExpiredException: $message';
}

class InvalidQuestionnaireResponseException implements Exception {
  final String message;
  final Map<String, String>? validationErrors;

  const InvalidQuestionnaireResponseException({
    required this.message,
    this.validationErrors,
  });

  @override
  String toString() => 'InvalidQuestionnaireResponseException: $message';
}

class BrandingNotFoundException implements Exception {
  final String message;

  const BrandingNotFoundException({
    required this.message,
  });

  @override
  String toString() => 'BrandingNotFoundException: $message';
}

// ============================================================================
// Response-Specific Exceptions (Phase 1)
// ============================================================================

/// Thrown when response save operation fails
class ResponseSaveException implements Exception {
  final String message;
  final String sectionKey;
  final List<String> questionKeys;

  const ResponseSaveException({
    required this.message,
    required this.sectionKey,
    this.questionKeys = const [],
  });

  @override
  String toString() => 'ResponseSaveException: $message (section: $sectionKey)';
}

/// Thrown when submission is incomplete
class SubmissionIncompleteException implements Exception {
  final String message;
  final List<MissingQuestion> missingQuestions;

  const SubmissionIncompleteException({
    required this.message,
    required this.missingQuestions,
  });

  @override
  String toString() =>
      'SubmissionIncompleteException: $message (missing: ${missingQuestions.length} questions)';
}

/// Represents a missing required question
class MissingQuestion {
  final String sectionKey;
  final String questionKey;
  final String questionText;

  const MissingQuestion({
    required this.sectionKey,
    required this.questionKey,
    required this.questionText,
  });

  @override
  String toString() => '$questionText ($sectionKey.$questionKey)';
}

/// Thrown when response validation fails
class ResponseValidationException implements Exception {
  final String message;
  final String questionKey;
  final String validationRule;

  const ResponseValidationException({
    required this.message,
    required this.questionKey,
    required this.validationRule,
  });

  @override
  String toString() =>
      'ResponseValidationException: $message (question: $questionKey, rule: $validationRule)';
}
