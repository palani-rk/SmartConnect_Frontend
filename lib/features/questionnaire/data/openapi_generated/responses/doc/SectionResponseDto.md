# questionnaire_responses_api.model.SectionResponseDto

## Load the model package
```dart
import 'package:questionnaire_responses_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**submissionId** | **String** |  | 
**sectionKey** | **String** |  | 
**status** | **String** |  | 
**lastSavedAt** | [**DateTime**](DateTime.md) |  | 
**progress** | [**SectionProgressDto**](SectionProgressDto.md) |  | 
**startedAt** | [**JsonObject**](.md) |  | [optional] 
**completedAt** | [**JsonObject**](.md) |  | [optional] 
**completionMessage** | [**JsonObject**](.md) |  | [optional] 
**questionResponses** | [**BuiltList&lt;QuestionResponseInputDto&gt;**](QuestionResponseInputDto.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


