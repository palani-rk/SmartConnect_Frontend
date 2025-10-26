//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:questionnaire_responses_api/src/model/section_progress_dto.dart';
import 'package:questionnaire_responses_api/src/model/question_response_input_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_response_dto.g.dart';

/// SectionResponseDto
///
/// Properties:
/// * [id]
/// * [submissionId]
/// * [sectionKey]
/// * [status]
/// * [lastSavedAt]
/// * [progress]
/// * [startedAt]
/// * [completedAt]
/// * [completionMessage]
/// * [questionResponses]
@BuiltValue()
abstract class SectionResponseDto
    implements Built<SectionResponseDto, SectionResponseDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'submissionId')
  String get submissionId;

  @BuiltValueField(wireName: r'sectionKey')
  String get sectionKey;

  @BuiltValueField(wireName: r'status')
  SectionResponseDtoStatusEnum get status;
  // enum statusEnum {  not_started,  in_progress,  completed,  };

  @BuiltValueField(wireName: r'lastSavedAt')
  DateTime get lastSavedAt;

  @BuiltValueField(wireName: r'progress')
  SectionProgressDto get progress;

  @BuiltValueField(wireName: r'startedAt')
  JsonObject? get startedAt;

  @BuiltValueField(wireName: r'completedAt')
  JsonObject? get completedAt;

  @BuiltValueField(wireName: r'completionMessage')
  JsonObject? get completionMessage;

  @BuiltValueField(wireName: r'questionResponses')
  BuiltList<QuestionResponseInputDto>? get questionResponses;

  SectionResponseDto._();

  factory SectionResponseDto([void updates(SectionResponseDtoBuilder b)]) =
      _$SectionResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionResponseDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionResponseDto> get serializer =>
      _$SectionResponseDtoSerializer();
}

class _$SectionResponseDtoSerializer
    implements PrimitiveSerializer<SectionResponseDto> {
  @override
  final Iterable<Type> types = const [SectionResponseDto, _$SectionResponseDto];

  @override
  final String wireName = r'SectionResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'submissionId';
    yield serializers.serialize(
      object.submissionId,
      specifiedType: const FullType(String),
    );
    yield r'sectionKey';
    yield serializers.serialize(
      object.sectionKey,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SectionResponseDtoStatusEnum),
    );
    yield r'lastSavedAt';
    yield serializers.serialize(
      object.lastSavedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'progress';
    yield serializers.serialize(
      object.progress,
      specifiedType: const FullType(SectionProgressDto),
    );
    if (object.startedAt != null) {
      yield r'startedAt';
      yield serializers.serialize(
        object.startedAt,
        specifiedType: const FullType(JsonObject),
      );
    }
    if (object.completedAt != null) {
      yield r'completedAt';
      yield serializers.serialize(
        object.completedAt,
        specifiedType: const FullType(JsonObject),
      );
    }
    if (object.completionMessage != null) {
      yield r'completionMessage';
      yield serializers.serialize(
        object.completionMessage,
        specifiedType: const FullType(JsonObject),
      );
    }
    if (object.questionResponses != null) {
      yield r'questionResponses';
      yield serializers.serialize(
        object.questionResponses,
        specifiedType:
            const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionResponseDto object, {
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
    required SectionResponseDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'submissionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.submissionId = valueDes;
          break;
        case r'sectionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionKey = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SectionResponseDtoStatusEnum),
          ) as SectionResponseDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'lastSavedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastSavedAt = valueDes;
          break;
        case r'progress':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SectionProgressDto),
          ) as SectionProgressDto;
          result.progress.replace(valueDes);
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.startedAt = valueDes;
          break;
        case r'completedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.completedAt = valueDes;
          break;
        case r'completionMessage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.completionMessage = valueDes;
          break;
        case r'questionResponses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(QuestionResponseInputDto)]),
          ) as BuiltList<QuestionResponseInputDto>;
          result.questionResponses.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionResponseDtoBuilder();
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

class SectionResponseDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'not_started')
  static const SectionResponseDtoStatusEnum notStarted =
      _$sectionResponseDtoStatusEnum_notStarted;
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const SectionResponseDtoStatusEnum inProgress =
      _$sectionResponseDtoStatusEnum_inProgress;
  @BuiltValueEnumConst(wireName: r'completed')
  static const SectionResponseDtoStatusEnum completed =
      _$sectionResponseDtoStatusEnum_completed;

  static Serializer<SectionResponseDtoStatusEnum> get serializer =>
      _$sectionResponseDtoStatusEnumSerializer;

  const SectionResponseDtoStatusEnum._(String name) : super(name);

  static BuiltSet<SectionResponseDtoStatusEnum> get values =>
      _$sectionResponseDtoStatusEnumValues;
  static SectionResponseDtoStatusEnum valueOf(String name) =>
      _$sectionResponseDtoStatusEnumValueOf(name);
}
