# questionnaire_responses_api.api.QuestionnaireResponsesIndividualQuestionsApi

## Load the API package
```dart
import 'package:questionnaire_responses_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**questionResponsesControllerDeleteQuestionResponse**](QuestionnaireResponsesIndividualQuestionsApi.md#questionresponsescontrollerdeletequestionresponse) | **DELETE** /api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey} | Delete individual question response
[**questionResponsesControllerGetQuestionResponse**](QuestionnaireResponsesIndividualQuestionsApi.md#questionresponsescontrollergetquestionresponse) | **GET** /api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey} | Get individual question response
[**questionResponsesControllerSaveMultipleResponses**](QuestionnaireResponsesIndividualQuestionsApi.md#questionresponsescontrollersavemultipleresponses) | **POST** /api/channels/{channelId}/questionnaires/{assignmentId}/responses | Save multiple question responses (legacy/auto-save support)
[**questionResponsesControllerSaveQuestionResponse**](QuestionnaireResponsesIndividualQuestionsApi.md#questionresponsescontrollersavequestionresponse) | **POST** /api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey} | Save or update individual question response


# **questionResponsesControllerDeleteQuestionResponse**
> questionResponsesControllerDeleteQuestionResponse(channelId, assignmentId, sectionKey, questionKey)

Delete individual question response

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesIndividualQuestionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key
final String questionKey = questionKey_example; // String | Question business key

try {
    api.questionResponsesControllerDeleteQuestionResponse(channelId, assignmentId, sectionKey, questionKey);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesIndividualQuestionsApi->questionResponsesControllerDeleteQuestionResponse: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 
 **questionKey** | **String**| Question business key | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **questionResponsesControllerGetQuestionResponse**
> QuestionResponseDto questionResponsesControllerGetQuestionResponse(channelId, assignmentId, sectionKey, questionKey)

Get individual question response

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesIndividualQuestionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key
final String questionKey = questionKey_example; // String | Question business key

try {
    final response = api.questionResponsesControllerGetQuestionResponse(channelId, assignmentId, sectionKey, questionKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesIndividualQuestionsApi->questionResponsesControllerGetQuestionResponse: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 
 **questionKey** | **String**| Question business key | 

### Return type

[**QuestionResponseDto**](QuestionResponseDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **questionResponsesControllerSaveMultipleResponses**
> SaveResponsesResultDto questionResponsesControllerSaveMultipleResponses(channelId, assignmentId, saveMultipleResponsesDto)

Save multiple question responses (legacy/auto-save support)

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesIndividualQuestionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final SaveMultipleResponsesDto saveMultipleResponsesDto = ; // SaveMultipleResponsesDto | 

try {
    final response = api.questionResponsesControllerSaveMultipleResponses(channelId, assignmentId, saveMultipleResponsesDto);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesIndividualQuestionsApi->questionResponsesControllerSaveMultipleResponses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **saveMultipleResponsesDto** | [**SaveMultipleResponsesDto**](SaveMultipleResponsesDto.md)|  | 

### Return type

[**SaveResponsesResultDto**](SaveResponsesResultDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **questionResponsesControllerSaveQuestionResponse**
> QuestionResponseDto questionResponsesControllerSaveQuestionResponse(channelId, assignmentId, sectionKey, questionKey)

Save or update individual question response

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesIndividualQuestionsApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key
final String questionKey = questionKey_example; // String | Question business key

try {
    final response = api.questionResponsesControllerSaveQuestionResponse(channelId, assignmentId, sectionKey, questionKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesIndividualQuestionsApi->questionResponsesControllerSaveQuestionResponse: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 
 **questionKey** | **String**| Question business key | 

### Return type

[**QuestionResponseDto**](QuestionResponseDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

