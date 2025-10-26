// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_rules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ValidationRulesImpl _$$ValidationRulesImplFromJson(
        Map<String, dynamic> json) =>
    _$ValidationRulesImpl(
      minLength: (json['minLength'] as num?)?.toInt(),
      maxLength: (json['maxLength'] as num?)?.toInt(),
      pattern: json['pattern'] as String?,
      minValue: json['minValue'] as num?,
      maxValue: json['maxValue'] as num?,
      allowedFileTypes: (json['allowedFileTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      maxFileSize: (json['maxFileSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ValidationRulesImplToJson(
        _$ValidationRulesImpl instance) =>
    <String, dynamic>{
      'minLength': instance.minLength,
      'maxLength': instance.maxLength,
      'pattern': instance.pattern,
      'minValue': instance.minValue,
      'maxValue': instance.maxValue,
      'allowedFileTypes': instance.allowedFileTypes,
      'maxFileSize': instance.maxFileSize,
    };
