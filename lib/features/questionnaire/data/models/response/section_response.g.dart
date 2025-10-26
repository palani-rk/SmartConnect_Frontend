// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SectionResponseImpl _$$SectionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SectionResponseImpl(
      sectionKey: json['sectionKey'] as String,
      questionResponses:
          (json['questionResponses'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, QuestionResponse.fromJson(e as Map<String, dynamic>)),
      ),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$$SectionResponseImplToJson(
        _$SectionResponseImpl instance) =>
    <String, dynamic>{
      'sectionKey': instance.sectionKey,
      'questionResponses': instance.questionResponses,
      'completedAt': instance.completedAt?.toIso8601String(),
    };
