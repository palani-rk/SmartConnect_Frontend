# questionnaire_responses_api.api.QuestionnaireResponsesSubmissionsApi

## Load the API package
```dart
import 'package:questionnaire_responses_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**submissionsControllerGetMyResponses**](QuestionnaireResponsesSubmissionsApi.md#submissionscontrollergetmyresponses) | **GET** /api/channels/{channelId}/questionnaires/{assignmentId}/my-responses | Get current user&#39;s response data
[**submissionsControllerGetMySubmission**](QuestionnaireResponsesSubmissionsApi.md#submissionscontrollergetmysubmission) | **GET** /api/channels/{channelId}/questionnaires/{assignmentId}/my-submission | Get current user&#39;s submission status
[**submissionsControllerSubmitQuestionnaire**](QuestionnaireResponsesSubmissionsApi.md#submissionscontrollersubmitquestionnaire) | **POST** /api/channels/{channelId}/questionnaires/{assignmentId}/submit | Submit questionnaire (final submission)


# **submissionsControllerGetMyResponses**
> submissionsControllerGetMyResponses(channelId, assignmentId)

Get current user's response data

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSubmissionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID

try {
    api.submissionsControllerGetMyResponses(channelId, assignmentId);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSubmissionsApi->submissionsControllerGetMyResponses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submissionsControllerGetMySubmission**
> SubmissionResponseDto submissionsControllerGetMySubmission(channelId, assignmentId)

Get current user's submission status

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSubmissionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID

try {
    final response = api.submissionsControllerGetMySubmission(channelId, assignmentId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSubmissionsApi->submissionsControllerGetMySubmission: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 

### Return type

[**SubmissionResponseDto**](SubmissionResponseDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **submissionsControllerSubmitQuestionnaire**
> SubmissionResponseDto submissionsControllerSubmitQuestionnaire(channelId, assignmentId)

Submit questionnaire (final submission)

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSubmissionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID

try {
    final response = api.submissionsControllerSubmitQuestionnaire(channelId, assignmentId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSubmissionsApi->submissionsControllerSubmitQuestionnaire: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 

### Return type

[**SubmissionResponseDto**](SubmissionResponseDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

