// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TemplateAssignmentImpl _$$TemplateAssignmentImplFromJson(
        Map<String, dynamic> json) =>
    _$TemplateAssignmentImpl(
      id: json['id'] as String,
      organizationId: json['organizationId'] as String,
      templateId: json['templateId'] as String,
      channelId: json['channelId'] as String,
      assignedBy: json['assignedBy'] as String,
      status: $enumDecode(_$AssignmentStatusEnumMap, json['status']),
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      customInstructions: json['customInstructions'] as String?,
      customTitle: json['customTitle'] as String?,
      allowPartialSubmissions: json['allowPartialSubmissions'] as bool? ?? true,
      allowResponseEditing: json['allowResponseEditing'] as bool? ?? true,
      maxResponsesPerUser: (json['maxResponsesPerUser'] as num?)?.toInt() ?? 1,
      assignmentSettings: json['assignmentSettings'] == null
          ? null
          : AssignmentSettings.fromJson(
              json['assignmentSettings'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      template: json['template'] == null
          ? null
          : Template.fromJson(json['template'] as Map<String, dynamic>),
      submissionStats: json['submissionStats'] == null
          ? null
          : SubmissionStats.fromJson(
              json['submissionStats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TemplateAssignmentImplToJson(
        _$TemplateAssignmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'organizationId': instance.organizationId,
      'templateId': instance.templateId,
      'channelId': instance.channelId,
      'assignedBy': instance.assignedBy,
      'status': _$AssignmentStatusEnumMap[instance.status]!,
      'dueDate': instance.dueDate?.toIso8601String(),
      'customInstructions': instance.customInstructions,
      'customTitle': instance.customTitle,
      'allowPartialSubmissions': instance.allowPartialSubmissions,
      'allowResponseEditing': instance.allowResponseEditing,
      'maxResponsesPerUser': instance.maxResponsesPerUser,
      'assignmentSettings': instance.assignmentSettings,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'template': instance.template,
      'submissionStats': instance.submissionStats,
    };

const _$AssignmentStatusEnumMap = {
  AssignmentStatus.active: 'active',
  AssignmentStatus.completed: 'completed',
  AssignmentStatus.expired: 'expired',
  AssignmentStatus.cancelled: 'cancelled',
};
