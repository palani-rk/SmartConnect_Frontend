// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_section_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SaveSectionResponseDtoSectionStatusEnum
_$saveSectionResponseDtoSectionStatusEnum_notStarted =
    const SaveSectionResponseDtoSectionStatusEnum._('notStarted');
const SaveSectionResponseDtoSectionStatusEnum
_$saveSectionResponseDtoSectionStatusEnum_inProgress =
    const SaveSectionResponseDtoSectionStatusEnum._('inProgress');
const SaveSectionResponseDtoSectionStatusEnum
_$saveSectionResponseDtoSectionStatusEnum_completed =
    const SaveSectionResponseDtoSectionStatusEnum._('completed');

SaveSectionResponseDtoSectionStatusEnum
_$saveSectionResponseDtoSectionStatusEnumValueOf(String name) {
  switch (name) {
    case 'notStarted':
      return _$saveSectionResponseDtoSectionStatusEnum_notStarted;
    case 'inProgress':
      return _$saveSectionResponseDtoSectionStatusEnum_inProgress;
    case 'completed':
      return _$saveSectionResponseDtoSectionStatusEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SaveSectionResponseDtoSectionStatusEnum>
_$saveSectionResponseDtoSectionStatusEnumValues =
    BuiltSet<SaveSectionResponseDtoSectionStatusEnum>(
      const <SaveSectionResponseDtoSectionStatusEnum>[
        _$saveSectionResponseDtoSectionStatusEnum_notStarted,
        _$saveSectionResponseDtoSectionStatusEnum_inProgress,
        _$saveSectionResponseDtoSectionStatusEnum_completed,
      ],
    );

Serializer<SaveSectionResponseDtoSectionStatusEnum>
_$saveSectionResponseDtoSectionStatusEnumSerializer =
    _$SaveSectionResponseDtoSectionStatusEnumSerializer();

class _$SaveSectionResponseDtoSectionStatusEnumSerializer
    implements PrimitiveSerializer<SaveSectionResponseDtoSectionStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'notStarted': 'not_started',
    'inProgress': 'in_progress',
    'completed': 'completed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'not_started': 'notStarted',
    'in_progress': 'inProgress',
    'completed': 'completed',
  };

  @override
  final Iterable<Type> types = const <Type>[
    SaveSectionResponseDtoSectionStatusEnum,
  ];
  @override
  final String wireName = 'SaveSectionResponseDtoSectionStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    SaveSectionResponseDtoSectionStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SaveSectionResponseDtoSectionStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SaveSectionResponseDtoSectionStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SaveSectionResponseDto extends SaveSectionResponseDto {
  @override
  final BuiltList<QuestionResponseInputDto> questionResponses;
  @override
  final SaveSectionResponseDtoSectionStatusEnum? sectionStatus;
  @override
  final bool? autoSave;

  factory _$SaveSectionResponseDto([
    void Function(SaveSectionResponseDtoBuilder)? updates,
  ]) => (SaveSectionResponseDtoBuilder()..update(updates))._build();

  _$SaveSectionResponseDto._({
    required this.questionResponses,
    this.sectionStatus,
    this.autoSave,
  }) : super._();
  @override
  SaveSectionResponseDto rebuild(
    void Function(SaveSectionResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SaveSectionResponseDtoBuilder toBuilder() =>
      SaveSectionResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SaveSectionResponseDto &&
        questionResponses == other.questionResponses &&
        sectionStatus == other.sectionStatus &&
        autoSave == other.autoSave;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, questionResponses.hashCode);
    _$hash = $jc(_$hash, sectionStatus.hashCode);
    _$hash = $jc(_$hash, autoSave.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SaveSectionResponseDto')
          ..add('questionResponses', questionResponses)
          ..add('sectionStatus', sectionStatus)
          ..add('autoSave', autoSave))
        .toString();
  }
}

class SaveSectionResponseDtoBuilder
    implements Builder<SaveSectionResponseDto, SaveSectionResponseDtoBuilder> {
  _$SaveSectionResponseDto? _$v;

  ListBuilder<QuestionResponseInputDto>? _questionResponses;
  ListBuilder<QuestionResponseInputDto> get questionResponses =>
      _$this._questionResponses ??= ListBuilder<QuestionResponseInputDto>();
  set questionResponses(
    ListBuilder<QuestionResponseInputDto>? questionResponses,
  ) => _$this._questionResponses = questionResponses;

  SaveSectionResponseDtoSectionStatusEnum? _sectionStatus;
  SaveSectionResponseDtoSectionStatusEnum? get sectionStatus =>
      _$this._sectionStatus;
  set sectionStatus(SaveSectionResponseDtoSectionStatusEnum? sectionStatus) =>
      _$this._sectionStatus = sectionStatus;

  bool? _autoSave;
  bool? get autoSave => _$this._autoSave;
  set autoSave(bool? autoSave) => _$this._autoSave = autoSave;

  SaveSectionResponseDtoBuilder() {
    SaveSectionResponseDto._defaults(this);
  }

  SaveSectionResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _questionResponses = $v.questionResponses.toBuilder();
      _sectionStatus = $v.sectionStatus;
      _autoSave = $v.autoSave;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SaveSectionResponseDto other) {
    _$v = other as _$SaveSectionResponseDto;
  }

  @override
  void update(void Function(SaveSectionResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SaveSectionResponseDto build() => _build();

  _$SaveSectionResponseDto _build() {
    _$SaveSectionResponseDto _$result;
    try {
      _$result =
          _$v ??
          _$SaveSectionResponseDto._(
            questionResponses: questionResponses.build(),
            sectionStatus: sectionStatus,
            autoSave: autoSave,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'questionResponses';
        questionResponses.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SaveSectionResponseDto',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
