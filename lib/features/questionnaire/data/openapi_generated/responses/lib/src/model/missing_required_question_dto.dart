//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'missing_required_question_dto.g.dart';

/// MissingRequiredQuestionDto
///
/// Properties:
/// * [sectionKey]
/// * [questionKey]
/// * [questionText]
@BuiltValue()
abstract class MissingRequiredQuestionDto
    implements
        Built<MissingRequiredQuestionDto, MissingRequiredQuestionDtoBuilder> {
  @BuiltValueField(wireName: r'sectionKey')
  String get sectionKey;

  @BuiltValueField(wireName: r'questionKey')
  String get questionKey;

  @BuiltValueField(wireName: r'questionText')
  String get questionText;

  MissingRequiredQuestionDto._();

  factory MissingRequiredQuestionDto(
          [void updates(MissingRequiredQuestionDtoBuilder b)]) =
      _$MissingRequiredQuestionDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MissingRequiredQuestionDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MissingRequiredQuestionDto> get serializer =>
      _$MissingRequiredQuestionDtoSerializer();
}

class _$MissingRequiredQuestionDtoSerializer
    implements PrimitiveSerializer<MissingRequiredQuestionDto> {
  @override
  final Iterable<Type> types = const [
    MissingRequiredQuestionDto,
    _$MissingRequiredQuestionDto
  ];

  @override
  final String wireName = r'MissingRequiredQuestionDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MissingRequiredQuestionDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sectionKey';
    yield serializers.serialize(
      object.sectionKey,
      specifiedType: const FullType(String),
    );
    yield r'questionKey';
    yield serializers.serialize(
      object.questionKey,
      specifiedType: const FullType(String),
    );
    yield r'questionText';
    yield serializers.serialize(
      object.questionText,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MissingRequiredQuestionDto object, {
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
    required MissingRequiredQuestionDtoBuilder result,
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
        case r'questionKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.questionKey = valueDes;
          break;
        case r'questionText':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.questionText = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MissingRequiredQuestionDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MissingRequiredQuestionDtoBuilder();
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
