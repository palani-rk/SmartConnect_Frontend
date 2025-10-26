//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:questionnaire_responses_api/src/date_serializer.dart';
import 'package:questionnaire_responses_api/src/model/date.dart';

import 'package:questionnaire_responses_api/src/model/incomplete_submission_error_dto.dart';
import 'package:questionnaire_responses_api/src/model/missing_required_question_dto.dart';
import 'package:questionnaire_responses_api/src/model/progress_data_dto.dart';
import 'package:questionnaire_responses_api/src/model/question_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/question_response_input_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_multiple_responses_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_question_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_responses_result_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_section_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_section_response_result_dto.dart';
import 'package:questionnaire_responses_api/src/model/section_progress_detail_dto.dart';
import 'package:questionnaire_responses_api/src/model/section_progress_dto.dart';
import 'package:questionnaire_responses_api/src/model/section_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/submission_response_dto.dart';

part 'serializers.g.dart';

@SerializersFor([
  IncompleteSubmissionErrorDto,
  MissingRequiredQuestionDto,
  ProgressDataDto,
  QuestionResponseDto,
  QuestionResponseInputDto,
  SaveMultipleResponsesDto,
  SaveQuestionResponseDto,
  SaveResponsesResultDto,
  SaveSectionResponseDto,
  SaveSectionResponseResultDto,
  SectionProgressDetailDto,
  SectionProgressDto,
  SectionResponseDto,
  SubmissionResponseDto,
])
Serializers serializers = (_$serializers.toBuilder()
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
