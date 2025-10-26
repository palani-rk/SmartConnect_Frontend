//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'save_question_response_dto.g.dart';

/// SaveQuestionResponseDto
///
/// Properties:
/// * [questionKey] - Question key
/// * [sectionKey] - Section key
/// * [responseValue] - Response value (varies by question type)
/// * [responseMetadata] - Additional response metadata
@BuiltValue()
abstract class SaveQuestionResponseDto
    implements Built<SaveQuestionResponseDto, SaveQuestionResponseDtoBuilder> {
  /// Question key
  @BuiltValueField(wireName: r'questionKey')
  String get questionKey;

  /// Section key
  @BuiltValueField(wireName: r'sectionKey')
  String get sectionKey;

  /// Response value (varies by question type)
  @BuiltValueField(wireName: r'responseValue')
  JsonObject get responseValue;

  /// Additional response metadata
  @BuiltValueField(wireName: r'responseMetadata')
  JsonObject? get responseMetadata;

  SaveQuestionResponseDto._();

  factory SaveQuestionResponseDto(
          [void updates(SaveQuestionResponseDtoBuilder b)]) =
      _$SaveQuestionResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SaveQuestionResponseDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SaveQuestionResponseDto> get serializer =>
      _$SaveQuestionResponseDtoSerializer();
}

class _$SaveQuestionResponseDtoSerializer
    implements PrimitiveSerializer<SaveQuestionResponseDto> {
  @override
  final Iterable<Type> types = const [
    SaveQuestionResponseDto,
    _$SaveQuestionResponseDto
  ];

  @override
  final String wireName = r'SaveQuestionResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SaveQuestionResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    SaveQuestionResponseDto object, {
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
    required SaveQuestionResponseDtoBuilder result,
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
  SaveQuestionResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SaveQuestionResponseDtoBuilder();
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
