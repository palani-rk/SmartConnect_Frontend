import 'package:test/test.dart';
import 'package:questionnaire_responses_api/questionnaire_responses_api.dart';

/// tests for QuestionnaireResponsesSubmissionsApi
void main() {
  final instance =
      QuestionnaireResponsesApi().getQuestionnaireResponsesSubmissionsApi();

  group(QuestionnaireResponsesSubmissionsApi, () {
    // Get current user's response data
    //
    //Future submissionsControllerGetMyResponses(String channelId, String assignmentId) async
    test('test submissionsControllerGetMyResponses', () async {
      // TODO
    });

    // Get current user's submission status
    //
    //Future<SubmissionResponseDto> submissionsControllerGetMySubmission(String channelId, String assignmentId) async
    test('test submissionsControllerGetMySubmission', () async {
      // TODO
    });

    // Submit questionnaire (final submission)
    //
    //Future<SubmissionResponseDto> submissionsControllerSubmitQuestionnaire(String channelId, String assignmentId) async
    test('test submissionsControllerSubmitQuestionnaire', () async {
      // TODO
    });
  });
}
