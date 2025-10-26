// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionResponseImpl _$$QuestionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$QuestionResponseImpl(
      questionKey: json['questionKey'] as String,
      sectionKey: json['sectionKey'] as String,
      value: json['value'],
      answeredAt: DateTime.parse(json['answeredAt'] as String),
    );

Map<String, dynamic> _$$QuestionResponseImplToJson(
        _$QuestionResponseImpl instance) =>
    <String, dynamic>{
      'questionKey': instance.questionKey,
      'sectionKey': instance.sectionKey,
      'value': instance.value,
      'answeredAt': instance.answeredAt.toIso8601String(),
    };
