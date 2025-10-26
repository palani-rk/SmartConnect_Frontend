//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_progress_detail_dto.g.dart';

/// SectionProgressDetailDto
///
/// Properties:
/// * [sectionKey]
/// * [sectionTitle]
/// * [status]
/// * [totalQuestions]
/// * [answeredQuestions]
/// * [requiredQuestions]
/// * [answeredRequiredQuestions]
/// * [completionPercentage]
/// * [isComplete]
/// * [startedAt]
/// * [completedAt]
/// * [estimatedTimeToComplete]
@BuiltValue()
abstract class SectionProgressDetailDto
    implements
        Built<SectionProgressDetailDto, SectionProgressDetailDtoBuilder> {
  @BuiltValueField(wireName: r'sectionKey')
  String get sectionKey;

  @BuiltValueField(wireName: r'sectionTitle')
  String get sectionTitle;

  @BuiltValueField(wireName: r'status')
  SectionProgressDetailDtoStatusEnum get status;
  // enum statusEnum {  not_started,  in_progress,  completed,  };

  @BuiltValueField(wireName: r'totalQuestions')
  num get totalQuestions;

  @BuiltValueField(wireName: r'answeredQuestions')
  num get answeredQuestions;

  @BuiltValueField(wireName: r'requiredQuestions')
  num get requiredQuestions;

  @BuiltValueField(wireName: r'answeredRequiredQuestions')
  num get answeredRequiredQuestions;

  @BuiltValueField(wireName: r'completionPercentage')
  num get completionPercentage;

  @BuiltValueField(wireName: r'isComplete')
  bool get isComplete;

  @BuiltValueField(wireName: r'startedAt')
  JsonObject? get startedAt;

  @BuiltValueField(wireName: r'completedAt')
  JsonObject? get completedAt;

  @BuiltValueField(wireName: r'estimatedTimeToComplete')
  JsonObject? get estimatedTimeToComplete;

  SectionProgressDetailDto._();

  factory SectionProgressDetailDto(
          [void updates(SectionProgressDetailDtoBuilder b)]) =
      _$SectionProgressDetailDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionProgressDetailDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionProgressDetailDto> get serializer =>
      _$SectionProgressDetailDtoSerializer();
}

class _$SectionProgressDetailDtoSerializer
    implements PrimitiveSerializer<SectionProgressDetailDto> {
  @override
  final Iterable<Type> types = const [
    SectionProgressDetailDto,
    _$SectionProgressDetailDto
  ];

  @override
  final String wireName = r'SectionProgressDetailDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionProgressDetailDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sectionKey';
    yield serializers.serialize(
      object.sectionKey,
      specifiedType: const FullType(String),
    );
    yield r'sectionTitle';
    yield serializers.serialize(
      object.sectionTitle,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SectionProgressDetailDtoStatusEnum),
    );
    yield r'totalQuestions';
    yield serializers.serialize(
      object.totalQuestions,
      specifiedType: const FullType(num),
    );
    yield r'answeredQuestions';
    yield serializers.serialize(
      object.answeredQuestions,
      specifiedType: const FullType(num),
    );
    yield r'requiredQuestions';
    yield serializers.serialize(
      object.requiredQuestions,
      specifiedType: const FullType(num),
    );
    yield r'answeredRequiredQuestions';
    yield serializers.serialize(
      object.answeredRequiredQuestions,
      specifiedType: const FullType(num),
    );
    yield r'completionPercentage';
    yield serializers.serialize(
      object.completionPercentage,
      specifiedType: const FullType(num),
    );
    yield r'isComplete';
    yield serializers.serialize(
      object.isComplete,
      specifiedType: const FullType(bool),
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
    if (object.estimatedTimeToComplete != null) {
      yield r'estimatedTimeToComplete';
      yield serializers.serialize(
        object.estimatedTimeToComplete,
        specifiedType: const FullType(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionProgressDetailDto object, {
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
    required SectionProgressDetailDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sectionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionKey = valueDes;
          break;
        case r'sectionTitle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionTitle = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SectionProgressDetailDtoStatusEnum),
          ) as SectionProgressDetailDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'totalQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalQuestions = valueDes;
          break;
        case r'answeredQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.answeredQuestions = valueDes;
          break;
        case r'requiredQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.requiredQuestions = valueDes;
          break;
        case r'answeredRequiredQuestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.answeredRequiredQuestions = valueDes;
          break;
        case r'completionPercentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.completionPercentage = valueDes;
          break;
        case r'isComplete':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isComplete = valueDes;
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
        case r'estimatedTimeToComplete':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.estimatedTimeToComplete = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionProgressDetailDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionProgressDetailDtoBuilder();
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

class SectionProgressDetailDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'not_started')
  static const SectionProgressDetailDtoStatusEnum notStarted =
      _$sectionProgressDetailDtoStatusEnum_notStarted;
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const SectionProgressDetailDtoStatusEnum inProgress =
      _$sectionProgressDetailDtoStatusEnum_inProgress;
  @BuiltValueEnumConst(wireName: r'completed')
  static const SectionProgressDetailDtoStatusEnum completed =
      _$sectionProgressDetailDtoStatusEnum_completed;

  static Serializer<SectionProgressDetailDtoStatusEnum> get serializer =>
      _$sectionProgressDetailDtoStatusEnumSerializer;

  const SectionProgressDetailDtoStatusEnum._(String name) : super(name);

  static BuiltSet<SectionProgressDetailDtoStatusEnum> get values =>
      _$sectionProgressDetailDtoStatusEnumValues;
  static SectionProgressDetailDtoStatusEnum valueOf(String name) =>
      _$sectionProgressDetailDtoStatusEnumValueOf(name);
}
