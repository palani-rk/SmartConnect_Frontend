import 'package:json_annotation/json_annotation.dart';

/// Question input types - matches backend QuestionInputType enum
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
