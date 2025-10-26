//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'question_response_input_dto.g.dart';

/// QuestionResponseInputDto
///
/// Properties:
/// * [questionKey] - Question key
/// * [value] - Response value (varies by question type)
/// * [metadata] - Additional response metadata
@BuiltValue()
abstract class QuestionResponseInputDto
    implements
        Built<QuestionResponseInputDto, QuestionResponseInputDtoBuilder> {
  /// Question key
  @BuiltValueField(wireName: r'questionKey')
  String get questionKey;

  /// Response value (varies by question type)
  @BuiltValueField(wireName: r'value')
  JsonObject get value;

  /// Additional response metadata
  @BuiltValueField(wireName: r'metadata')
  JsonObject? get metadata;

  QuestionResponseInputDto._();

  factory QuestionResponseInputDto(
          [void updates(QuestionResponseInputDtoBuilder b)]) =
      _$QuestionResponseInputDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuestionResponseInputDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuestionResponseInputDto> get serializer =>
      _$QuestionResponseInputDtoSerializer();
}

class _$QuestionResponseInputDtoSerializer
    implements PrimitiveSerializer<QuestionResponseInputDto> {
  @override
  final Iterable<Type> types = const [
    QuestionResponseInputDto,
    _$QuestionResponseInputDto
  ];

  @override
  final String wireName = r'QuestionResponseInputDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuestionResponseInputDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'questionKey';
    yield serializers.serialize(
      object.questionKey,
      specifiedType: const FullType(String),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(JsonObject),
    );
    if (object.metadata != null) {
      yield r'metadata';
      yield serializers.serialize(
        object.metadata,
        specifiedType: const FullType(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuestionResponseInputDto object, {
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
    required QuestionResponseInputDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'questionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.questionKey = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.value = valueDes;
          break;
        case r'metadata':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.metadata = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuestionResponseInputDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuestionResponseInputDtoBuilder();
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
