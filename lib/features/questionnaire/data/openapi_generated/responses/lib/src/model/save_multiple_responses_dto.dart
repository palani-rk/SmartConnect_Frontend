//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:questionnaire_responses_api/src/model/save_question_response_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'save_multiple_responses_dto.g.dart';

/// SaveMultipleResponsesDto
///
/// Properties:
/// * [responses] - Array of question responses
/// * [sectionKey] - Section key if saving entire section
/// * [autoSave] - Whether this is an auto-save operation
@BuiltValue()
abstract class SaveMultipleResponsesDto
    implements
        Built<SaveMultipleResponsesDto, SaveMultipleResponsesDtoBuilder> {
  /// Array of question responses
  @BuiltValueField(wireName: r'responses')
  BuiltList<SaveQuestionResponseDto> get responses;

  /// Section key if saving entire section
  @BuiltValueField(wireName: r'sectionKey')
  String? get sectionKey;

  /// Whether this is an auto-save operation
  @BuiltValueField(wireName: r'autoSave')
  bool? get autoSave;

  SaveMultipleResponsesDto._();

  factory SaveMultipleResponsesDto(
          [void updates(SaveMultipleResponsesDtoBuilder b)]) =
      _$SaveMultipleResponsesDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SaveMultipleResponsesDtoBuilder b) =>
      b..autoSave = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<SaveMultipleResponsesDto> get serializer =>
      _$SaveMultipleResponsesDtoSerializer();
}

class _$SaveMultipleResponsesDtoSerializer
    implements PrimitiveSerializer<SaveMultipleResponsesDto> {
  @override
  final Iterable<Type> types = const [
    SaveMultipleResponsesDto,
    _$SaveMultipleResponsesDto
  ];

  @override
  final String wireName = r'SaveMultipleResponsesDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SaveMultipleResponsesDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'responses';
    yield serializers.serialize(
      object.responses,
      specifiedType:
          const FullType(BuiltList, [FullType(SaveQuestionResponseDto)]),
    );
    if (object.sectionKey != null) {
      yield r'sectionKey';
      yield serializers.serialize(
        object.sectionKey,
        specifiedType: const FullType(String),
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
    SaveMultipleResponsesDto object, {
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
    required SaveMultipleResponsesDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'responses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(SaveQuestionResponseDto)]),
          ) as BuiltList<SaveQuestionResponseDto>;
          result.responses.replace(valueDes);
          break;
        case r'sectionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionKey = valueDes;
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
  SaveMultipleResponsesDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SaveMultipleResponsesDtoBuilder();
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
