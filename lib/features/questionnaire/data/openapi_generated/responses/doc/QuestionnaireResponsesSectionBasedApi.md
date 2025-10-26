# questionnaire_responses_api.api.QuestionnaireResponsesSectionBasedApi

## Load the API package
```dart
import 'package:questionnaire_responses_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**sectionResponsesControllerGetSectionResponses**](QuestionnaireResponsesSectionBasedApi.md#sectionresponsescontrollergetsectionresponses) | **GET** /api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses | Get section responses for current user
[**sectionResponsesControllerGetSectionStatus**](QuestionnaireResponsesSectionBasedApi.md#sectionresponsescontrollergetsectionstatus) | **GET** /api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/status | Get section status for current user
[**sectionResponsesControllerSaveSectionResponses**](QuestionnaireResponsesSectionBasedApi.md#sectionresponsescontrollersavesectionresponses) | **POST** /api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses | Save section responses (bulk operation)


# **sectionResponsesControllerGetSectionResponses**
> sectionResponsesControllerGetSectionResponses(channelId, assignmentId, sectionKey)

Get section responses for current user

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSectionBasedApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key

try {
    api.sectionResponsesControllerGetSectionResponses(channelId, assignmentId, sectionKey);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSectionBasedApi->sectionResponsesControllerGetSectionResponses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 

### Return type

void (empty response body)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sectionResponsesControllerGetSectionStatus**
> SectionResponseDto sectionResponsesControllerGetSectionStatus(channelId, assignmentId, sectionKey)

Get section status for current user

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSectionBasedApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key

try {
    final response = api.sectionResponsesControllerGetSectionStatus(channelId, assignmentId, sectionKey);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSectionBasedApi->sectionResponsesControllerGetSectionStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 

### Return type

[**SectionResponseDto**](SectionResponseDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sectionResponsesControllerSaveSectionResponses**
> SaveSectionResponseResultDto sectionResponsesControllerSaveSectionResponses(channelId, assignmentId, sectionKey, saveSectionResponseDto)

Save section responses (bulk operation)

### Example
```dart
import 'package:questionnaire_responses_api/api.dart';

final api = QuestionnaireResponsesApi().getQuestionnaireResponsesSectionBasedApi();
final String channelId = channelId_example; // String | Channel UUID
final String assignmentId = assignmentId_example; // String | Assignment UUID
final String sectionKey = sectionKey_example; // String | Section business key
final SaveSectionResponseDto saveSectionResponseDto = ; // SaveSectionResponseDto | 

try {
    final response = api.sectionResponsesControllerSaveSectionResponses(channelId, assignmentId, sectionKey, saveSectionResponseDto);
    print(response);
} catch on DioException (e) {
    print('Exception when calling QuestionnaireResponsesSectionBasedApi->sectionResponsesControllerSaveSectionResponses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **channelId** | **String**| Channel UUID | 
 **assignmentId** | **String**| Assignment UUID | 
 **sectionKey** | **String**| Section business key | 
 **saveSectionResponseDto** | [**SaveSectionResponseDto**](SaveSectionResponseDto.md)|  | 

### Return type

[**SaveSectionResponseResultDto**](SaveSectionResponseResultDto.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

