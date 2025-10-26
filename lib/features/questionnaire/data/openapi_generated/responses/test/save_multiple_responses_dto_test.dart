import 'package:test/test.dart';
import 'package:questionnaire_responses_api/questionnaire_responses_api.dart';

// tests for SaveMultipleResponsesDto
void main() {
  final instance = SaveMultipleResponsesDtoBuilder();
  // TODO add properties to the builder and call build()

  group(SaveMultipleResponsesDto, () {
    // Array of question responses
    // BuiltList<SaveQuestionResponseDto> responses
    test('to test the property `responses`', () async {
      // TODO
    });

    // Section key if saving entire section
    // String sectionKey
    test('to test the property `sectionKey`', () async {
      // TODO
    });

    // Whether this is an auto-save operation
    // bool autoSave (default value: true)
    test('to test the property `autoSave`', () async {
      // TODO
    });
  });
}
