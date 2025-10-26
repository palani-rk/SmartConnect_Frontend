// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TemplateImpl _$$TemplateImplFromJson(Map<String, dynamic> json) =>
    _$TemplateImpl(
      id: json['id'] as String,
      organizationId: json['organizationId'] as String?,
      name: json['name'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      status: $enumDecodeNullable(_$TemplateStatusEnumMap, json['status']),
      version: (json['version'] as num?)?.toInt(),
      createdBy: json['createdBy'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      sections: (json['sections'] as List<dynamic>?)
          ?.map((e) => Section.fromJson(e as Map<String, dynamic>))
          .toList(),
      sectionsCount: (json['sectionsCount'] as num?)?.toInt(),
      questionsCount: (json['questionsCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TemplateImplToJson(_$TemplateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'organizationId': instance.organizationId,
      'name': instance.name,
      'title': instance.title,
      'description': instance.description,
      'status': _$TemplateStatusEnumMap[instance.status],
      'version': instance.version,
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'sections': instance.sections,
      'sectionsCount': instance.sectionsCount,
      'questionsCount': instance.questionsCount,
    };

const _$TemplateStatusEnumMap = {
  TemplateStatus.draft: 'draft',
  TemplateStatus.active: 'active',
  TemplateStatus.archived: 'archived',
};
