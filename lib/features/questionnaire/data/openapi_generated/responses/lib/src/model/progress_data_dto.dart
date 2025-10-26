//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:questionnaire_responses_api/src/model/section_progress_detail_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'progress_data_dto.g.dart';

/// ProgressDataDto
///
/// Properties:
/// * [totalSections]
/// * [completedSections]
/// * [totalQuestions]
/// * [answeredQuestions]
/// * [overallProgress]
/// * [sectionProgress]
/// * [estimatedTimeRemaining]
/// * [averageTimePerSection]
/// * [totalTimeSpent]
@BuiltValue()
abstract class ProgressDataDto
    implements Built<ProgressDataDto, ProgressDataDtoBuilder> {
  @BuiltValueField(wireName: r'totalSections')
  num get totalSections;

  @BuiltValueField(wireName: r'completedSections')
  num get completedSections;

  @BuiltValueField(wireName: r'totalQuestions')
  num get totalQuestions;

  @BuiltValueField(wireName: r'answeredQuestions')
  num get answeredQuestions;

  @BuiltValueField(wireName: r'overallProgress')
  num get overallProgress;

  @BuiltValueField(wireName: r'sectionProgress')
  BuiltList<SectionProgressDetailDto> get sectionProgress;

  @BuiltValueField(wireName: r'estimatedTimeRemaining')
  num? get estimatedTimeRemaining;

  @BuiltValueField(wireName: r'averageTimePerSection')
  num? get averageTimePerSection;

  @BuiltValueField(wireName: r'totalTimeSpent')
  num? get totalTimeSpent;

  ProgressDataDto._();

  factory ProgressDataDto([void updates(ProgressDataDtoBuilder b)]) =
      _$ProgressDataDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProgressDataDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProgressDataDto> get serializer =>
      _$ProgressDataDtoSerializer();
}

class _$ProgressDataDtoSerializer
    implements PrimitiveSerializer<ProgressDataDto> {
  @override
  final Iterable<Type> types = const [ProgressDataDto, _$ProgressDataDto];

  @override
  final String wireName = r'ProgressDataDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProgressDataDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'totalSections';
    yield serializers.serialize(
      object.totalSections,
      specifiedType: const FullType(num),
    );
    yield r'completedSections';
    yield serializers.serialize(
      object.completedSections,
      specifiedType: const FullType(num),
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
    yield r'overallProgress';
    yield serializers.serialize(
      object.overallProgress,
      specifiedType: const FullType(num),
    );
    yield r'sectionProgress';
    yield serializers.serialize(
      object.sectionProgress,
      specifiedType:
          const FullType(BuiltList, [FullType(SectionProgressDetailDto)]),
    );
    if (object.estimatedTimeRemaining != null) {
      yield r'estimatedTimeRemaining';
      yield serializers.serialize(
        object.estimatedTimeRemaining,
        specifiedType: const FullType(num),
      );
    }
    if (object.averageTimePerSection != null) {
      yield r'averageTimePerSection';
      yield serializers.serialize(
        object.averageTimePerSection,
        specifiedType: const FullType(num),
      );
    }
    if (object.totalTimeSpent != null) {
      yield r'totalTimeSpent';
      yield serializers.serialize(
        object.totalTimeSpent,
        specifiedType: const FullType(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProgressDataDto object, {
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
    required ProgressDataDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'totalSections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalSections = valueDes;
          break;
        case r'completedSections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.completedSections = valueDes;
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
        case r'overallProgress':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.overallProgress = valueDes;
          break;
        case r'sectionProgress':
          final valueDes = serializers.deserialize(
            value,
            specifiedType:
                const FullType(BuiltList, [FullType(SectionProgressDetailDto)]),
          ) as BuiltList<SectionProgressDetailDto>;
          result.sectionProgress.replace(valueDes);
          break;
        case r'estimatedTimeRemaining':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.estimatedTimeRemaining = valueDes;
          break;
        case r'averageTimePerSection':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.averageTimePerSection = valueDes;
          break;
        case r'totalTimeSpent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalTimeSpent = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProgressDataDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProgressDataDtoBuilder();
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
