//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:questionnaire_responses_api/src/model/missing_required_question_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incomplete_submission_error_dto.g.dart';

/// IncompleteSubmissionErrorDto
///
/// Properties:
/// * [error]
/// * [message]
/// * [missingRequired]
@BuiltValue()
abstract class IncompleteSubmissionErrorDto
    implements
        Built<IncompleteSubmissionErrorDto,
            IncompleteSubmissionErrorDtoBuilder> {
  @BuiltValueField(wireName: r'error')
  String get error;

  @BuiltValueField(wireName: r'message')
  String get message;

  @BuiltValueField(wireName: r'missingRequired')
  BuiltList<MissingRequiredQuestionDto> get missingRequired;

  IncompleteSubmissionErrorDto._();

  factory IncompleteSubmissionErrorDto(
          [void updates(IncompleteSubmissionErrorDtoBuilder b)]) =
      _$IncompleteSubmissionErrorDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncompleteSubmissionErrorDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncompleteSubmissionErrorDto> get serializer =>
      _$IncompleteSubmissionErrorDtoSerializer();
}

class _$IncompleteSubmissionErrorDtoSerializer
    implements PrimitiveSerializer<IncompleteSubmissionErrorDto> {
  @override
  final Iterable<Type> types = const [
    IncompleteSubmissionErrorDto,
    _$IncompleteSubmissionErrorDto
  ];

  @override
  final String wireName = r'IncompleteSubmissionErrorDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncompleteSubmissionErrorDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'error';
    yield serializers.serialize(
      object.error,
      specifiedType: const FullType(String),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    yield r'missingRequired';
    yield serializers.serialize(
      object.missingRequired,
      specifiedType:
          const FullType(BuiltList, [FullType(MissingRequiredQuestionDto)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncompleteSubmissionErrorDto object, {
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
    required IncompleteSubmissionErrorDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.error = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'missingRequired':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(
                BuiltList, [FullType(MissingRequiredQuestionDto)]),
          ) as BuiltList<MissingRequiredQuestionDto>;
          result.missingRequired.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncompleteSubmissionErrorDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncompleteSubmissionErrorDtoBuilder();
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
