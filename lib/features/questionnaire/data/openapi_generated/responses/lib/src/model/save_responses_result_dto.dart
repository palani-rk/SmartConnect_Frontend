//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:questionnaire_responses_api/src/model/question_response_dto.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'save_responses_result_dto.g.dart';

/// SaveResponsesResultDto
///
/// Properties:
/// * [submissionId]
/// * [status]
/// * [lastSavedAt]
/// * [savedResponses]
/// * [progressData]
@BuiltValue()
abstract class SaveResponsesResultDto
    implements Built<SaveResponsesResultDto, SaveResponsesResultDtoBuilder> {
  @BuiltValueField(wireName: r'submissionId')
  String get submissionId;

  @BuiltValueField(wireName: r'status')
  SaveResponsesResultDtoStatusEnum get status;
  // enum statusEnum {  not_started,  in_progress,  submitted,  completed,  };

  @BuiltValueField(wireName: r'lastSavedAt')
  DateTime get lastSavedAt;

  @BuiltValueField(wireName: r'savedResponses')
  BuiltList<QuestionResponseDto> get savedResponses;

  @BuiltValueField(wireName: r'progressData')
  JsonObject get progressData;

  SaveResponsesResultDto._();

  factory SaveResponsesResultDto(
          [void updates(SaveResponsesResultDtoBuilder b)]) =
      _$SaveResponsesResultDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SaveResponsesResultDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SaveResponsesResultDto> get serializer =>
      _$SaveResponsesResultDtoSerializer();
}

class _$SaveResponsesResultDtoSerializer
    implements PrimitiveSerializer<SaveResponsesResultDto> {
  @override
  final Iterable<Type> types = const [
    SaveResponsesResultDto,
    _$SaveResponsesResultDto
  ];

  @override
  final String wireName = r'SaveResponsesResultDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SaveResponsesResultDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'submissionId';
    yield serializers.serialize(
      object.submissionId,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SaveResponsesResultDtoStatusEnum),
    );
    yield r'lastSavedAt';
    yield serializers.serialize(
      object.lastSavedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'savedResponses';
    yield serializers.serialize(
      object.savedResponses,
      specifiedType: const FullType(BuiltList, [FullType(QuestionResponseDto)]),
    );
    yield r'progressData';
    yield serializers.serialize(
      object.progressData,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SaveResponsesResultDto object, {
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
    required SaveResponsesResultDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'submissionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.submissionId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SaveResponsesResultDtoStatusEnum),
          ) as SaveResponsesResultDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'lastSavedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastSavedAt = valueDes;
          break;
        case r'savedResponses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(QuestionResponseDto)]),
          ) as BuiltList<QuestionResponseDto>;
          result.savedResponses.replace(valueDes);
          break;
        case r'progressData':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.progressData = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SaveResponsesResultDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SaveResponsesResultDtoBuilder();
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

class SaveResponsesResultDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'not_started')
  static const SaveResponsesResultDtoStatusEnum notStarted =
      _$saveResponsesResultDtoStatusEnum_notStarted;
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const SaveResponsesResultDtoStatusEnum inProgress =
      _$saveResponsesResultDtoStatusEnum_inProgress;
  @BuiltValueEnumConst(wireName: r'submitted')
  static const SaveResponsesResultDtoStatusEnum submitted =
      _$saveResponsesResultDtoStatusEnum_submitted;
  @BuiltValueEnumConst(wireName: r'completed')
  static const SaveResponsesResultDtoStatusEnum completed =
      _$saveResponsesResultDtoStatusEnum_completed;

  static Serializer<SaveResponsesResultDtoStatusEnum> get serializer =>
      _$saveResponsesResultDtoStatusEnumSerializer;

  const SaveResponsesResultDtoStatusEnum._(String name) : super(name);

  static BuiltSet<SaveResponsesResultDtoStatusEnum> get values =>
      _$saveResponsesResultDtoStatusEnumValues;
  static SaveResponsesResultDtoStatusEnum valueOf(String name) =>
      _$saveResponsesResultDtoStatusEnumValueOf(name);
}
