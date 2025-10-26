// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssignmentSettingsImpl _$$AssignmentSettingsImplFromJson(
        Map<String, dynamic> json) =>
    _$AssignmentSettingsImpl(
      hiddenSections: (json['hiddenSections'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      requiredOverrides:
          (json['requiredOverrides'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as bool),
      ),
      customValidation: json['customValidation'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$AssignmentSettingsImplToJson(
        _$AssignmentSettingsImpl instance) =>
    <String, dynamic>{
      'hiddenSections': instance.hiddenSections,
      'requiredOverrides': instance.requiredOverrides,
      'customValidation': instance.customValidation,
    };
