//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_response_dto.g.dart';

/// QuestionResponseDto
///
/// Properties:
/// * [id]
/// * [questionKey]
/// * [sectionKey]
/// * [responseValue]
/// * [answeredAt]
/// * [updatedAt]
/// * [responseMetadata]
@BuiltValue()
abstract class QuestionResponseDto
    implements Built<QuestionResponseDto, QuestionResponseDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'questionKey')
  String get questionKey;

  @BuiltValueField(wireName: r'sectionKey')
  String get sectionKey;

  @BuiltValueField(wireName: r'responseValue')
  JsonObject get responseValue;

  @BuiltValueField(wireName: r'answeredAt')
  DateTime get answeredAt;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'responseMetadata')
  JsonObject? get responseMetadata;

  QuestionResponseDto._();

  factory QuestionResponseDto([void updates(QuestionResponseDtoBuilder b)]) =
      _$QuestionResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionResponseDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionResponseDto> get serializer =>
      _$QuestionResponseDtoSerializer();
}

class _$QuestionResponseDtoSerializer
    implements PrimitiveSerializer<QuestionResponseDto> {
  @override
  final Iterable<Type> types = const [
    QuestionResponseDto,
    _$QuestionResponseDto
  ];

  @override
  final String wireName = r'QuestionResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'questionKey';
    yield serializers.serialize(
      object.questionKey,
      specifiedType: const FullType(String),
    );
    yield r'sectionKey';
    yield serializers.serialize(
      object.sectionKey,
      specifiedType: const FullType(String),
    );
    yield r'responseValue';
    yield serializers.serialize(
      object.responseValue,
      specifiedType: const FullType(JsonObject),
    );
    yield r'answeredAt';
    yield serializers.serialize(
      object.answeredAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.responseMetadata != null) {
      yield r'responseMetadata';
      yield serializers.serialize(
        object.responseMetadata,
        specifiedType: const FullType(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionResponseDto object, {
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
    required QuestionResponseDtoBuilder result,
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
        case r'questionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.questionKey = valueDes;
          break;
        case r'sectionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sectionKey = valueDes;
          break;
        case r'responseValue':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.responseValue = valueDes;
          break;
        case r'answeredAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.answeredAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'responseMetadata':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.responseMetadata = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionResponseDtoBuilder();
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
