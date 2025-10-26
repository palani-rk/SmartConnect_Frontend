import 'package:test/test.dart';
import 'package:questionnaire_responses_api/questionnaire_responses_api.dart';

/// tests for QuestionnaireResponsesSectionBasedApi
void main() {
  final instance =
      QuestionnaireResponsesApi().getQuestionnaireResponsesSectionBasedApi();

  group(QuestionnaireResponsesSectionBasedApi, () {
    // Get section responses for current user
    //
    //Future sectionResponsesControllerGetSectionResponses(String channelId, String assignmentId, String sectionKey) async
    test('test sectionResponsesControllerGetSectionResponses', () async {
      // TODO
    });

    // Get section status for current user
    //
    //Future<SectionResponseDto> sectionResponsesControllerGetSectionStatus(String channelId, String assignmentId, String sectionKey) async
    test('test sectionResponsesControllerGetSectionStatus', () async {
      // TODO
    });

    // Save section responses (bulk operation)
    //
    //Future<SaveSectionResponseResultDto> sectionResponsesControllerSaveSectionResponses(String channelId, String assignmentId, String sectionKey, SaveSectionResponseDto saveSectionResponseDto) async
    test('test sectionResponsesControllerSaveSectionResponses', () async {
      // TODO
    });
  });
}
