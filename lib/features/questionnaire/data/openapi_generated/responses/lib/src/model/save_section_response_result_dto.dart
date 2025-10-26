//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:questionnaire_responses_api/src/model/question_response_input_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:questionnaire_responses_api/src/model/section_response_dto.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'save_section_response_result_dto.g.dart';

/// SaveSectionResponseResultDto
///
/// Properties:
/// * [sectionResponse]
/// * [savedQuestions]
/// * [submissionProgress]
@BuiltValue()
abstract class SaveSectionResponseResultDto
    implements
        Built<SaveSectionResponseResultDto,
            SaveSectionResponseResultDtoBuilder> {
  @BuiltValueField(wireName: r'sectionResponse')
  SectionResponseDto get sectionResponse;

  @BuiltValueField(wireName: r'savedQuestions')
  BuiltList<QuestionResponseInputDto> get savedQuestions;

  @BuiltValueField(wireName: r'submissionProgress')
  JsonObject get submissionProgress;

  SaveSectionResponseResultDto._();

  factory SaveSectionResponseResultDto(
          [void updates(SaveSectionResponseResultDtoBuilder b)]) =
      _$SaveSectionResponseResultDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SaveSectionResponseResultDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SaveSectionResponseResultDto> get serializer =>
      _$SaveSectionResponseResultDtoSerializer();
}

class _$SaveSectionResponseResultDtoSerializer
    implements PrimitiveSerializer<SaveSectionResponseResultDto> {
  @override
  final Iterable<Type> types = const [
    SaveSectionResponseResultDto,
    _$SaveSectionResponseResultDto
  ];

  @override
  final String wireName = r'SaveSectionResponseResultDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SaveSectionResponseResultDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sectionResponse';
    yield serializers.serialize(
      object.sectionResponse,
      specifiedType: const FullType(SectionResponseDto),
    );
    yield r'savedQuestions';
    yield serializers.serialize(
      object.savedQuestions,
      specifiedType:
          const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
    );
    yield r'submissionProgress';
    yield serializers.serialize(
      object.submissionProgress,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SaveSectionResponseResultDto object, {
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
    required SaveSectionResponseResultDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sectionResponse':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SectionResponseDto),
          ) as SectionResponseDto;
          result.sectionResponse.replace(valueDes);
          break;
        case r'savedQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
          ) as BuiltList<QuestionResponseInputDto>;
          result.savedQuestions.replace(valueDes);
          break;
        case r'submissionProgress':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.submissionProgress = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SaveSectionResponseResultDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SaveSectionResponseResultDtoBuilder();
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
