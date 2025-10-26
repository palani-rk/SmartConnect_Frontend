//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'section_progress_dto.g.dart';

/// SectionProgressDto
///
/// Properties:
/// * [totalQuestions]
/// * [answeredQuestions]
/// * [requiredQuestions]
/// * [answeredRequiredQuestions]
/// * [completionPercentage]
@BuiltValue()
abstract class SectionProgressDto
    implements Built<SectionProgressDto, SectionProgressDtoBuilder> {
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

  SectionProgressDto._();

  factory SectionProgressDto([void updates(SectionProgressDtoBuilder b)]) =
      _$SectionProgressDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SectionProgressDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SectionProgressDto> get serializer =>
      _$SectionProgressDtoSerializer();
}

class _$SectionProgressDtoSerializer
    implements PrimitiveSerializer<SectionProgressDto> {
  @override
  final Iterable<Type> types = const [SectionProgressDto, _$SectionProgressDto];

  @override
  final String wireName = r'SectionProgressDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SectionProgressDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    SectionProgressDto object, {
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
    required SectionProgressDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SectionProgressDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SectionProgressDtoBuilder();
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
