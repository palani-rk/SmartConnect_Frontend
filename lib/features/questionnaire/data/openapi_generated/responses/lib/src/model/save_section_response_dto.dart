//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:questionnaire_responses_api/src/model/question_response_input_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'save_section_response_dto.g.dart';

/// SaveSectionResponseDto
///
/// Properties:
/// * [questionResponses] - Array of question responses
/// * [sectionStatus] - Section status
/// * [autoSave] - Whether this is an auto-save operation
@BuiltValue()
abstract class SaveSectionResponseDto
    implements Built<SaveSectionResponseDto, SaveSectionResponseDtoBuilder> {
  /// Array of question responses
  @BuiltValueField(wireName: r'questionResponses')
  BuiltList<QuestionResponseInputDto> get questionResponses;

  /// Section status
  @BuiltValueField(wireName: r'sectionStatus')
  SaveSectionResponseDtoSectionStatusEnum? get sectionStatus;
  // enum sectionStatusEnum {  not_started,  in_progress,  completed,  };

  /// Whether this is an auto-save operation
  @BuiltValueField(wireName: r'autoSave')
  bool? get autoSave;

  SaveSectionResponseDto._();

  factory SaveSectionResponseDto(
          [void updates(SaveSectionResponseDtoBuilder b)]) =
      _$SaveSectionResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SaveSectionResponseDtoBuilder b) => b..autoSave = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<SaveSectionResponseDto> get serializer =>
      _$SaveSectionResponseDtoSerializer();
}

class _$SaveSectionResponseDtoSerializer
    implements PrimitiveSerializer<SaveSectionResponseDto> {
  @override
  final Iterable<Type> types = const [
    SaveSectionResponseDto,
    _$SaveSectionResponseDto
  ];

  @override
  final String wireName = r'SaveSectionResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SaveSectionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'questionResponses';
    yield serializers.serialize(
      object.questionResponses,
      specifiedType:
          const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
    );
    if (object.sectionStatus != null) {
      yield r'sectionStatus';
      yield serializers.serialize(
        object.sectionStatus,
        specifiedType: const FullType(SaveSectionResponseDtoSectionStatusEnum),
      );
    }
    if (object.autoSave != null) {
      yield r'autoSave';
      yield serializers.serialize(
        object.autoSave,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SaveSectionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object,
            specifiedType: specifiedType)
        .toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SaveSectionResponseDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'questionResponses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
          ) as BuiltList<QuestionResponseInputDto>;
          result.questionResponses.replace(valueDes);
          break;
        case r'sectionStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(SaveSectionResponseDtoSectionStatusEnum),
          ) as SaveSectionResponseDtoSectionStatusEnum;
          result.sectionStatus = valueDes;
          break;
        case r'autoSave':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.autoSave = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SaveSectionResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SaveSectionResponseDtoBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class SaveSectionResponseDtoSectionStatusEnum extends EnumClass {
  /// Section status
  @BuiltValueEnumConst(wireName: r'not_started')
  static const SaveSectionResponseDtoSectionStatusEnum notStarted =
      _$saveSectionResponseDtoSectionStatusEnum_notStarted;

  /// Section status
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const SaveSectionResponseDtoSectionStatusEnum inProgress =
      _$saveSectionResponseDtoSectionStatusEnum_inProgress;

  /// Section status
  @BuiltValueEnumConst(wireName: r'completed')
  static const SaveSectionResponseDtoSectionStatusEnum completed =
      _$saveSectionResponseDtoSectionStatusEnum_completed;

  static Serializer<SaveSectionResponseDtoSectionStatusEnum> get serializer =>
      _$saveSectionResponseDtoSectionStatusEnumSerializer;

  const SaveSectionResponseDtoSectionStatusEnum._(String name) : super(name);

  static BuiltSet<SaveSectionResponseDtoSectionStatusEnum> get values =>
      _$saveSectionResponseDtoSectionStatusEnumValues;
  static SaveSectionResponseDtoSectionStatusEnum valueOf(String name) =>
      _$saveSectionResponseDtoSectionStatusEnumValueOf(name);
}
