import 'package:test/test.dart';
import 'package:questionnaire_responses_api/questionnaire_responses_api.dart';

/// tests for QuestionnaireResponsesIndividualQuestionsApi
void main() {
  final instance = QuestionnaireResponsesApi()
      .getQuestionnaireResponsesIndividualQuestionsApi();

  group(QuestionnaireResponsesIndividualQuestionsApi, () {
    // Delete individual question response
    //
    //Future questionResponsesControllerDeleteQuestionResponse(String channelId, String assignmentId, String sectionKey, String questionKey) async
    test('test questionResponsesControllerDeleteQuestionResponse', () async {
      // TODO
    });

    // Get individual question response
    //
    //Future<QuestionResponseDto> questionResponsesControllerGetQuestionResponse(String channelId, String assignmentId, String sectionKey, String questionKey) async
    test('test questionResponsesControllerGetQuestionResponse', () async {
      // TODO
    });

    // Save multiple question responses (legacy/auto-save support)
    //
    //Future<SaveResponsesResultDto> questionResponsesControllerSaveMultipleResponses(String channelId, String assignmentId, SaveMultipleResponsesDto saveMultipleResponsesDto) async
    test('test questionResponsesControllerSaveMultipleResponses', () async {
      // TODO
    });

    // Save or update individual question response
    //
    //Future<QuestionResponseDto> questionResponsesControllerSaveQuestionResponse(String channelId, String assignmentId, String sectionKey, String questionKey) async
    test('test questionResponsesControllerSaveQuestionResponse', () async {
      // TODO
    });
  });
}
