// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SectionResponseDtoStatusEnum _$sectionResponseDtoStatusEnum_notStarted =
    const SectionResponseDtoStatusEnum._('notStarted');
const SectionResponseDtoStatusEnum _$sectionResponseDtoStatusEnum_inProgress =
    const SectionResponseDtoStatusEnum._('inProgress');
const SectionResponseDtoStatusEnum _$sectionResponseDtoStatusEnum_completed =
    const SectionResponseDtoStatusEnum._('completed');

SectionResponseDtoStatusEnum _$sectionResponseDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'notStarted':
      return _$sectionResponseDtoStatusEnum_notStarted;
    case 'inProgress':
      return _$sectionResponseDtoStatusEnum_inProgress;
    case 'completed':
      return _$sectionResponseDtoStatusEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SectionResponseDtoStatusEnum>
_$sectionResponseDtoStatusEnumValues =
    BuiltSet<SectionResponseDtoStatusEnum>(const <SectionResponseDtoStatusEnum>[
      _$sectionResponseDtoStatusEnum_notStarted,
      _$sectionResponseDtoStatusEnum_inProgress,
      _$sectionResponseDtoStatusEnum_completed,
    ]);

Serializer<SectionResponseDtoStatusEnum>
_$sectionResponseDtoStatusEnumSerializer =
    _$SectionResponseDtoStatusEnumSerializer();

class _$SectionResponseDtoStatusEnumSerializer
    implements PrimitiveSerializer<SectionResponseDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[SectionResponseDtoStatusEnum];
  @override
  final String wireName = 'SectionResponseDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    SectionResponseDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SectionResponseDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SectionResponseDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SectionResponseDto extends SectionResponseDto {
  @override
  final String id;
  @override
  final String submissionId;
  @override
  final String sectionKey;
  @override
  final SectionResponseDtoStatusEnum status;
  @override
  final DateTime lastSavedAt;
  @override
  final SectionProgressDto progress;
  @override
  final JsonObject? startedAt;
  @override
  final JsonObject? completedAt;
  @override
  final JsonObject? completionMessage;
  @override
  final BuiltList<QuestionResponseInputDto>? questionResponses;

  factory _$SectionResponseDto([
    void Function(SectionResponseDtoBuilder)? updates,
  ]) => (SectionResponseDtoBuilder()..update(updates))._build();

  _$SectionResponseDto._({
    required this.id,
    required this.submissionId,
    required this.sectionKey,
    required this.status,
    required this.lastSavedAt,
    required this.progress,
    this.startedAt,
    this.completedAt,
    this.completionMessage,
    this.questionResponses,
  }) : super._();
  @override
  SectionResponseDto rebuild(
    void Function(SectionResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SectionResponseDtoBuilder toBuilder() =>
      SectionResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionResponseDto &&
        id == other.id &&
        submissionId == other.submissionId &&
        sectionKey == other.sectionKey &&
        status == other.status &&
        lastSavedAt == other.lastSavedAt &&
        progress == other.progress &&
        startedAt == other.startedAt &&
        completedAt == other.completedAt &&
        completionMessage == other.completionMessage &&
        questionResponses == other.questionResponses;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, submissionId.hashCode);
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, lastSavedAt.hashCode);
    _$hash = $jc(_$hash, progress.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, completedAt.hashCode);
    _$hash = $jc(_$hash, completionMessage.hashCode);
    _$hash = $jc(_$hash, questionResponses.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionResponseDto')
          ..add('id', id)
          ..add('submissionId', submissionId)
          ..add('sectionKey', sectionKey)
          ..add('status', status)
          ..add('lastSavedAt', lastSavedAt)
          ..add('progress', progress)
          ..add('startedAt', startedAt)
          ..add('completedAt', completedAt)
          ..add('completionMessage', completionMessage)
          ..add('questionResponses', questionResponses))
        .toString();
  }
}

class SectionResponseDtoBuilder
    implements Builder<SectionResponseDto, SectionResponseDtoBuilder> {
  _$SectionResponseDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _submissionId;
  String? get submissionId => _$this._submissionId;
  set submissionId(String? submissionId) => _$this._submissionId = submissionId;

  String? _sectionKey;
  String? get sectionKey => _$this._sectionKey;
  set sectionKey(String? sectionKey) => _$this._sectionKey = sectionKey;

  SectionResponseDtoStatusEnum? _status;
  SectionResponseDtoStatusEnum? get status => _$this._status;
  set status(SectionResponseDtoStatusEnum? status) => _$this._status = status;

  DateTime? _lastSavedAt;
  DateTime? get lastSavedAt => _$this._lastSavedAt;
  set lastSavedAt(DateTime? lastSavedAt) => _$this._lastSavedAt = lastSavedAt;

  SectionProgressDtoBuilder? _progress;
  SectionProgressDtoBuilder get progress =>
      _$this._progress ??= SectionProgressDtoBuilder();
  set progress(SectionProgressDtoBuilder? progress) =>
      _$this._progress = progress;

  JsonObject? _startedAt;
  JsonObject? get startedAt => _$this._startedAt;
  set startedAt(JsonObject? startedAt) => _$this._startedAt = startedAt;

  JsonObject? _completedAt;
  JsonObject? get completedAt => _$this._completedAt;
  set completedAt(JsonObject? completedAt) => _$this._completedAt = completedAt;

  JsonObject? _completionMessage;
  JsonObject? get completionMessage => _$this._completionMessage;
  set completionMessage(JsonObject? completionMessage) =>
      _$this._completionMessage = completionMessage;

  ListBuilder<QuestionResponseInputDto>? _questionResponses;
  ListBuilder<QuestionResponseInputDto> get questionResponses =>
      _$this._questionResponses ??= ListBuilder<QuestionResponseInputDto>();
  set questionResponses(
    ListBuilder<QuestionResponseInputDto>? questionResponses,
  ) => _$this._questionResponses = questionResponses;

  SectionResponseDtoBuilder() {
    SectionResponseDto._defaults(this);
  }

  SectionResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _submissionId = $v.submissionId;
      _sectionKey = $v.sectionKey;
      _status = $v.status;
      _lastSavedAt = $v.lastSavedAt;
      _progress = $v.progress.toBuilder();
      _startedAt = $v.startedAt;
      _completedAt = $v.completedAt;
      _completionMessage = $v.completionMessage;
      _questionResponses = $v.questionResponses?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionResponseDto other) {
    _$v = other as _$SectionResponseDto;
  }

  @override
  void update(void Function(SectionResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionResponseDto build() => _build();

  _$SectionResponseDto _build() {
    _$SectionResponseDto _$result;
    try {
      _$result =
          _$v ??
          _$SectionResponseDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'SectionResponseDto',
              'id',
            ),
            submissionId: BuiltValueNullFieldError.checkNotNull(
              submissionId,
              r'SectionResponseDto',
              'submissionId',
            ),
            sectionKey: BuiltValueNullFieldError.checkNotNull(
              sectionKey,
              r'SectionResponseDto',
              'sectionKey',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'SectionResponseDto',
              'status',
            ),
            lastSavedAt: BuiltValueNullFieldError.checkNotNull(
              lastSavedAt,
              r'SectionResponseDto',
              'lastSavedAt',
            ),
            progress: progress.build(),
            startedAt: startedAt,
            completedAt: completedAt,
            completionMessage: completionMessage,
            questionResponses: _questionResponses?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'progress';
        progress.build();

        _$failedField = 'questionResponses';
        _questionResponses?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SectionResponseDto',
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
