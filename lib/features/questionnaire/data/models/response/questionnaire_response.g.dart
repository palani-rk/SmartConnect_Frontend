// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questionnaire_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionnaireResponseDataImpl _$$QuestionnaireResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$QuestionnaireResponseDataImpl(
      assignmentId: json['assignmentId'] as String,
      channelId: json['channelId'] as String,
      sectionResponses: (json['sectionResponses'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, SectionResponse.fromJson(e as Map<String, dynamic>)),
      ),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$$QuestionnaireResponseDataImplToJson(
        _$QuestionnaireResponseDataImpl instance) =>
    <String, dynamic>{
      'assignmentId': instance.assignmentId,
      'channelId': instance.channelId,
      'sectionResponses': instance.sectionResponses,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
    };
