import 'package:flutter/material.dart';
import '../../../data/models/template/question.dart';
import '../../../data/models/common/enums.dart';
import 'text_question_input.dart';
import 'number_question_input.dart';
import 'single_select_input.dart';
import 'multi_select_input.dart';
import 'text_area_input.dart';

/// Dynamic input widget factory based on question type
/// Reusable component for all questionnaire screens
class QuestionInput extends StatelessWidget {
  final Question question;
  final dynamic currentValue;
  final ValueChanged<dynamic>? onChanged;
  final VoidCallback? onSubmit;

  const QuestionInput({
    super.key,
    required this.question,
    this.currentValue,
    this.onChanged,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    switch (question.inputType) {
      case QuestionInputType.textInput:
      case QuestionInputType.emailInput:
      case QuestionInputType.phoneInput:
        return TextQuestionInput(
          question: question,
          currentValue: currentValue?.toString(),
          onChanged: (value) => onChanged?.call(value),
          onSubmit: onSubmit,
        );

      case QuestionInputType.numberInput:
        return NumberQuestionInput(
          question: question,
          currentValue: currentValue?.toString(),
          onChanged: (value) => onChanged?.call(value),
          onSubmit: onSubmit,
        );

      case QuestionInputType.singleSelect:
      case QuestionInputType.radio:
        return SingleSelectInput(
          question: question,
          selectedValue: currentValue?.toString(),
          onChanged: (value) => onChanged?.call(value),
          onSubmit: onSubmit,
        );

      case QuestionInputType.multiSelect:
      case QuestionInputType.checkbox:
        return MultiSelectInput(
          question: question,
          selectedValues: currentValue is List
            ? (currentValue as List).map((e) => e.toString()).toList()
            : null,
          onChanged: (values) => onChanged?.call(values),
          onSubmit: onSubmit,
        );

      case QuestionInputType.textArea:
        return TextAreaInput(
          question: question,
          currentValue: currentValue?.toString(),
          onChanged: (value) => onChanged?.call(value),
          onSubmit: onSubmit,
        );

      case QuestionInputType.dateInput:
      case QuestionInputType.fileUpload:
        // TODO: Implement date picker and file upload in future phase
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Input type "${question.inputType.name}" not yet implemented',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        );
    }
  }
}