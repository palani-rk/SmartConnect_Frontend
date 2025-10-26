//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:questionnaire_responses_api/src/model/progress_data_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'submission_response_dto.g.dart';

/// SubmissionResponseDto
///
/// Properties:
/// * [id]
/// * [assignmentId]
/// * [userId]
/// * [status]
/// * [lastActivityAt]
/// * [progressData]
/// * [startedAt]
/// * [submittedAt]
/// * [assignment]
@BuiltValue()
abstract class SubmissionResponseDto
    implements Built<SubmissionResponseDto, SubmissionResponseDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'assignmentId')
  String get assignmentId;

  @BuiltValueField(wireName: r'userId')
  String get userId;

  @BuiltValueField(wireName: r'status')
  SubmissionResponseDtoStatusEnum get status;
  // enum statusEnum {  not_started,  in_progress,  submitted,  completed,  };

  @BuiltValueField(wireName: r'lastActivityAt')
  DateTime get lastActivityAt;

  @BuiltValueField(wireName: r'progressData')
  ProgressDataDto get progressData;

  @BuiltValueField(wireName: r'startedAt')
  JsonObject? get startedAt;

  @BuiltValueField(wireName: r'submittedAt')
  JsonObject? get submittedAt;

  @BuiltValueField(wireName: r'assignment')
  JsonObject? get assignment;

  SubmissionResponseDto._();

  factory SubmissionResponseDto(
      [void updates(SubmissionResponseDtoBuilder b)]) = _$SubmissionResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SubmissionResponseDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SubmissionResponseDto> get serializer =>
      _$SubmissionResponseDtoSerializer();
}

class _$SubmissionResponseDtoSerializer
    implements PrimitiveSerializer<SubmissionResponseDto> {
  @override
  final Iterable<Type> types = const [
    SubmissionResponseDto,
    _$SubmissionResponseDto
  ];

  @override
  final String wireName = r'SubmissionResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SubmissionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'assignmentId';
    yield serializers.serialize(
      object.assignmentId,
      specifiedType: const FullType(String),
    );
    yield r'userId';
    yield serializers.serialize(
      object.userId,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SubmissionResponseDtoStatusEnum),
    );
    yield r'lastActivityAt';
    yield serializers.serialize(
      object.lastActivityAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'progressData';
    yield serializers.serialize(
      object.progressData,
      specifiedType: const FullType(ProgressDataDto),
    );
    if (object.startedAt != null) {
      yield r'startedAt';
      yield serializers.serialize(
        object.startedAt,
        specifiedType: const FullType(JsonObject),
      );
    }
    if (object.submittedAt != null) {
      yield r'submittedAt';
      yield serializers.serialize(
        object.submittedAt,
        specifiedType: const FullType(JsonObject),
      );
    }
    if (object.assignment != null) {
      yield r'assignment';
      yield serializers.serialize(
        object.assignment,
        specifiedType: const FullType(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SubmissionResponseDto object, {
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
    required SubmissionResponseDtoBuilder result,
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
        case r'assignmentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.assignmentId = valueDes;
          break;
        case r'userId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.userId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SubmissionResponseDtoStatusEnum),
          ) as SubmissionResponseDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'lastActivityAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastActivityAt = valueDes;
          break;
        case r'progressData':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProgressDataDto),
          ) as ProgressDataDto;
          result.progressData.replace(valueDes);
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.startedAt = valueDes;
          break;
        case r'submittedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.submittedAt = valueDes;
          break;
        case r'assignment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.assignment = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SubmissionResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SubmissionResponseDtoBuilder();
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

class SubmissionResponseDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'not_started')
  static const SubmissionResponseDtoStatusEnum notStarted =
      _$submissionResponseDtoStatusEnum_notStarted;
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const SubmissionResponseDtoStatusEnum inProgress =
      _$submissionResponseDtoStatusEnum_inProgress;
  @BuiltValueEnumConst(wireName: r'submitted')
  static const SubmissionResponseDtoStatusEnum submitted =
      _$submissionResponseDtoStatusEnum_submitted;
  @BuiltValueEnumConst(wireName: r'completed')
  static const SubmissionResponseDtoStatusEnum completed =
      _$submissionResponseDtoStatusEnum_completed;

  static Serializer<SubmissionResponseDtoStatusEnum> get serializer =>
      _$submissionResponseDtoStatusEnumSerializer;

  const SubmissionResponseDtoStatusEnum._(String name) : super(name);

  static BuiltSet<SubmissionResponseDtoStatusEnum> get values =>
      _$submissionResponseDtoStatusEnumValues;
  static SubmissionResponseDtoStatusEnum valueOf(String name) =>
      _$submissionResponseDtoStatusEnumValueOf(name);
}
