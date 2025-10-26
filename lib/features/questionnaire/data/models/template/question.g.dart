// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionImpl _$$QuestionImplFromJson(Map<String, dynamic> json) =>
    _$QuestionImpl(
      id: json['id'] as String,
      sectionId: json['sectionId'] as String,
      questionKey: json['questionKey'] as String,
      questionText: json['questionText'] as String,
      inputType: $enumDecode(_$QuestionInputTypeEnumMap, json['inputType']),
      required: json['required'] as bool? ?? true,
      orderIndex: (json['orderIndex'] as num).toInt(),
      options:
          (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      validationRules: json['validationRules'] == null
          ? null
          : ValidationRules.fromJson(
              json['validationRules'] as Map<String, dynamic>),
      placeholder: json['placeholder'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$QuestionImplToJson(_$QuestionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sectionId': instance.sectionId,
      'questionKey': instance.questionKey,
      'questionText': instance.questionText,
      'inputType': _$QuestionInputTypeEnumMap[instance.inputType]!,
      'required': instance.required,
      'orderIndex': instance.orderIndex,
      'options': instance.options,
      'validationRules': instance.validationRules,
      'placeholder': instance.placeholder,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$QuestionInputTypeEnumMap = {
  QuestionInputType.textInput: 'text_input',
  QuestionInputType.textArea: 'text_area',
  QuestionInputType.numberInput: 'number_input',
  QuestionInputType.emailInput: 'email_input',
  QuestionInputType.phoneInput: 'phone_input',
  QuestionInputType.dateInput: 'date_input',
  QuestionInputType.singleSelect: 'single_select',
  QuestionInputType.multiSelect: 'multi_select',
  QuestionInputType.checkbox: 'checkbox',
  QuestionInputType.radio: 'radio',
  QuestionInputType.fileUpload: 'file_upload',
};
