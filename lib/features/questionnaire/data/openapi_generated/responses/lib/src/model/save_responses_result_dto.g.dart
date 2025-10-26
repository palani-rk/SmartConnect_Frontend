// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_responses_result_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SaveResponsesResultDtoStatusEnum
_$saveResponsesResultDtoStatusEnum_notStarted =
    const SaveResponsesResultDtoStatusEnum._('notStarted');
const SaveResponsesResultDtoStatusEnum
_$saveResponsesResultDtoStatusEnum_inProgress =
    const SaveResponsesResultDtoStatusEnum._('inProgress');
const SaveResponsesResultDtoStatusEnum
_$saveResponsesResultDtoStatusEnum_submitted =
    const SaveResponsesResultDtoStatusEnum._('submitted');
const SaveResponsesResultDtoStatusEnum
_$saveResponsesResultDtoStatusEnum_completed =
    const SaveResponsesResultDtoStatusEnum._('completed');

SaveResponsesResultDtoStatusEnum _$saveResponsesResultDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'notStarted':
      return _$saveResponsesResultDtoStatusEnum_notStarted;
    case 'inProgress':
      return _$saveResponsesResultDtoStatusEnum_inProgress;
    case 'submitted':
      return _$saveResponsesResultDtoStatusEnum_submitted;
    case 'completed':
      return _$saveResponsesResultDtoStatusEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SaveResponsesResultDtoStatusEnum>
_$saveResponsesResultDtoStatusEnumValues =
    BuiltSet<SaveResponsesResultDtoStatusEnum>(
      const <SaveResponsesResultDtoStatusEnum>[
        _$saveResponsesResultDtoStatusEnum_notStarted,
        _$saveResponsesResultDtoStatusEnum_inProgress,
        _$saveResponsesResultDtoStatusEnum_submitted,
        _$saveResponsesResultDtoStatusEnum_completed,
      ],
    );

Serializer<SaveResponsesResultDtoStatusEnum>
_$saveResponsesResultDtoStatusEnumSerializer =
    _$SaveResponsesResultDtoStatusEnumSerializer();

class _$SaveResponsesResultDtoStatusEnumSerializer
    implements PrimitiveSerializer<SaveResponsesResultDtoStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'notStarted': 'not_started',
    'inProgress': 'in_progress',
    'submitted': 'submitted',
    'completed': 'completed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'not_started': 'notStarted',
    'in_progress': 'inProgress',
    'submitted': 'submitted',
    'completed': 'completed',
  };

  @override
  final Iterable<Type> types = const <Type>[SaveResponsesResultDtoStatusEnum];
  @override
  final String wireName = 'SaveResponsesResultDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    SaveResponsesResultDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SaveResponsesResultDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SaveResponsesResultDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SaveResponsesResultDto extends SaveResponsesResultDto {
  @override
  final String submissionId;
  @override
  final SaveResponsesResultDtoStatusEnum status;
  @override
  final DateTime lastSavedAt;
  @override
  final BuiltList<QuestionResponseDto> savedResponses;
  @override
  final JsonObject progressData;

  factory _$SaveResponsesResultDto([
    void Function(SaveResponsesResultDtoBuilder)? updates,
  ]) => (SaveResponsesResultDtoBuilder()..update(updates))._build();

  _$SaveResponsesResultDto._({
    required this.submissionId,
    required this.status,
    required this.lastSavedAt,
    required this.savedResponses,
    required this.progressData,
  }) : super._();
  @override
  SaveResponsesResultDto rebuild(
    void Function(SaveResponsesResultDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SaveResponsesResultDtoBuilder toBuilder() =>
      SaveResponsesResultDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SaveResponsesResultDto &&
        submissionId == other.submissionId &&
        status == other.status &&
        lastSavedAt == other.lastSavedAt &&
        savedResponses == other.savedResponses &&
        progressData == other.progressData;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, submissionId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, lastSavedAt.hashCode);
    _$hash = $jc(_$hash, savedResponses.hashCode);
    _$hash = $jc(_$hash, progressData.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SaveResponsesResultDto')
          ..add('submissionId', submissionId)
          ..add('status', status)
          ..add('lastSavedAt', lastSavedAt)
          ..add('savedResponses', savedResponses)
          ..add('progressData', progressData))
        .toString();
  }
}

class SaveResponsesResultDtoBuilder
    implements Builder<SaveResponsesResultDto, SaveResponsesResultDtoBuilder> {
  _$SaveResponsesResultDto? _$v;

  String? _submissionId;
  String? get submissionId => _$this._submissionId;
  set submissionId(String? submissionId) => _$this._submissionId = submissionId;

  SaveResponsesResultDtoStatusEnum? _status;
  SaveResponsesResultDtoStatusEnum? get status => _$this._status;
  set status(SaveResponsesResultDtoStatusEnum? status) =>
      _$this._status = status;

  DateTime? _lastSavedAt;
  DateTime? get lastSavedAt => _$this._lastSavedAt;
  set lastSavedAt(DateTime? lastSavedAt) => _$this._lastSavedAt = lastSavedAt;

  ListBuilder<QuestionResponseDto>? _savedResponses;
  ListBuilder<QuestionResponseDto> get savedResponses =>
      _$this._savedResponses ??= ListBuilder<QuestionResponseDto>();
  set savedResponses(ListBuilder<QuestionResponseDto>? savedResponses) =>
      _$this._savedResponses = savedResponses;

  JsonObject? _progressData;
  JsonObject? get progressData => _$this._progressData;
  set progressData(JsonObject? progressData) =>
      _$this._progressData = progressData;

  SaveResponsesResultDtoBuilder() {
    SaveResponsesResultDto._defaults(this);
  }

  SaveResponsesResultDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _submissionId = $v.submissionId;
      _status = $v.status;
      _lastSavedAt = $v.lastSavedAt;
      _savedResponses = $v.savedResponses.toBuilder();
      _progressData = $v.progressData;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SaveResponsesResultDto other) {
    _$v = other as _$SaveResponsesResultDto;
  }

  @override
  void update(void Function(SaveResponsesResultDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SaveResponsesResultDto build() => _build();

  _$SaveResponsesResultDto _build() {
    _$SaveResponsesResultDto _$result;
    try {
      _$result =
          _$v ??
          _$SaveResponsesResultDto._(
            submissionId: BuiltValueNullFieldError.checkNotNull(
              submissionId,
              r'SaveResponsesResultDto',
              'submissionId',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'SaveResponsesResultDto',
              'status',
            ),
            lastSavedAt: BuiltValueNullFieldError.checkNotNull(
              lastSavedAt,
              r'SaveResponsesResultDto',
              'lastSavedAt',
            ),
            savedResponses: savedResponses.build(),
            progressData: BuiltValueNullFieldError.checkNotNull(
              progressData,
              r'SaveResponsesResultDto',
              'progressData',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'savedResponses';
        savedResponses.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SaveResponsesResultDto',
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
