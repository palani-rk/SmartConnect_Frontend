// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SubmissionResponseDtoStatusEnum
_$submissionResponseDtoStatusEnum_notStarted =
    const SubmissionResponseDtoStatusEnum._('notStarted');
const SubmissionResponseDtoStatusEnum
_$submissionResponseDtoStatusEnum_inProgress =
    const SubmissionResponseDtoStatusEnum._('inProgress');
const SubmissionResponseDtoStatusEnum
_$submissionResponseDtoStatusEnum_submitted =
    const SubmissionResponseDtoStatusEnum._('submitted');
const SubmissionResponseDtoStatusEnum
_$submissionResponseDtoStatusEnum_completed =
    const SubmissionResponseDtoStatusEnum._('completed');

SubmissionResponseDtoStatusEnum _$submissionResponseDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'notStarted':
      return _$submissionResponseDtoStatusEnum_notStarted;
    case 'inProgress':
      return _$submissionResponseDtoStatusEnum_inProgress;
    case 'submitted':
      return _$submissionResponseDtoStatusEnum_submitted;
    case 'completed':
      return _$submissionResponseDtoStatusEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SubmissionResponseDtoStatusEnum>
_$submissionResponseDtoStatusEnumValues =
    BuiltSet<SubmissionResponseDtoStatusEnum>(
      const <SubmissionResponseDtoStatusEnum>[
        _$submissionResponseDtoStatusEnum_notStarted,
        _$submissionResponseDtoStatusEnum_inProgress,
        _$submissionResponseDtoStatusEnum_submitted,
        _$submissionResponseDtoStatusEnum_completed,
      ],
    );

Serializer<SubmissionResponseDtoStatusEnum>
_$submissionResponseDtoStatusEnumSerializer =
    _$SubmissionResponseDtoStatusEnumSerializer();

class _$SubmissionResponseDtoStatusEnumSerializer
    implements PrimitiveSerializer<SubmissionResponseDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[SubmissionResponseDtoStatusEnum];
  @override
  final String wireName = 'SubmissionResponseDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    SubmissionResponseDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SubmissionResponseDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SubmissionResponseDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SubmissionResponseDto extends SubmissionResponseDto {
  @override
  final String id;
  @override
  final String assignmentId;
  @override
  final String userId;
  @override
  final SubmissionResponseDtoStatusEnum status;
  @override
  final DateTime lastActivityAt;
  @override
  final ProgressDataDto progressData;
  @override
  final JsonObject? startedAt;
  @override
  final JsonObject? submittedAt;
  @override
  final JsonObject? assignment;

  factory _$SubmissionResponseDto([
    void Function(SubmissionResponseDtoBuilder)? updates,
  ]) => (SubmissionResponseDtoBuilder()..update(updates))._build();

  _$SubmissionResponseDto._({
    required this.id,
    required this.assignmentId,
    required this.userId,
    required this.status,
    required this.lastActivityAt,
    required this.progressData,
    this.startedAt,
    this.submittedAt,
    this.assignment,
  }) : super._();
  @override
  SubmissionResponseDto rebuild(
    void Function(SubmissionResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SubmissionResponseDtoBuilder toBuilder() =>
      SubmissionResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SubmissionResponseDto &&
        id == other.id &&
        assignmentId == other.assignmentId &&
        userId == other.userId &&
        status == other.status &&
        lastActivityAt == other.lastActivityAt &&
        progressData == other.progressData &&
        startedAt == other.startedAt &&
        submittedAt == other.submittedAt &&
        assignment == other.assignment;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, assignmentId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, lastActivityAt.hashCode);
    _$hash = $jc(_$hash, progressData.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, submittedAt.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SubmissionResponseDto')
          ..add('id', id)
          ..add('assignmentId', assignmentId)
          ..add('userId', userId)
          ..add('status', status)
          ..add('lastActivityAt', lastActivityAt)
          ..add('progressData', progressData)
          ..add('startedAt', startedAt)
          ..add('submittedAt', submittedAt)
          ..add('assignment', assignment))
        .toString();
  }
}

class SubmissionResponseDtoBuilder
    implements Builder<SubmissionResponseDto, SubmissionResponseDtoBuilder> {
  _$SubmissionResponseDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _assignmentId;
  String? get assignmentId => _$this._assignmentId;
  set assignmentId(String? assignmentId) => _$this._assignmentId = assignmentId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  SubmissionResponseDtoStatusEnum? _status;
  SubmissionResponseDtoStatusEnum? get status => _$this._status;
  set status(SubmissionResponseDtoStatusEnum? status) =>
      _$this._status = status;

  DateTime? _lastActivityAt;
  DateTime? get lastActivityAt => _$this._lastActivityAt;
  set lastActivityAt(DateTime? lastActivityAt) =>
      _$this._lastActivityAt = lastActivityAt;

  ProgressDataDtoBuilder? _progressData;
  ProgressDataDtoBuilder get progressData =>
      _$this._progressData ??= ProgressDataDtoBuilder();
  set progressData(ProgressDataDtoBuilder? progressData) =>
      _$this._progressData = progressData;

  JsonObject? _startedAt;
  JsonObject? get startedAt => _$this._startedAt;
  set startedAt(JsonObject? startedAt) => _$this._startedAt = startedAt;

  JsonObject? _submittedAt;
  JsonObject? get submittedAt => _$this._submittedAt;
  set submittedAt(JsonObject? submittedAt) => _$this._submittedAt = submittedAt;

  JsonObject? _assignment;
  JsonObject? get assignment => _$this._assignment;
  set assignment(JsonObject? assignment) => _$this._assignment = assignment;

  SubmissionResponseDtoBuilder() {
    SubmissionResponseDto._defaults(this);
  }

  SubmissionResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _assignmentId = $v.assignmentId;
      _userId = $v.userId;
      _status = $v.status;
      _lastActivityAt = $v.lastActivityAt;
      _progressData = $v.progressData.toBuilder();
      _startedAt = $v.startedAt;
      _submittedAt = $v.submittedAt;
      _assignment = $v.assignment;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SubmissionResponseDto other) {
    _$v = other as _$SubmissionResponseDto;
  }

  @override
  void update(void Function(SubmissionResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SubmissionResponseDto build() => _build();

  _$SubmissionResponseDto _build() {
    _$SubmissionResponseDto _$result;
    try {
      _$result =
          _$v ??
          _$SubmissionResponseDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'SubmissionResponseDto',
              'id',
            ),
            assignmentId: BuiltValueNullFieldError.checkNotNull(
              assignmentId,
              r'SubmissionResponseDto',
              'assignmentId',
            ),
            userId: BuiltValueNullFieldError.checkNotNull(
              userId,
              r'SubmissionResponseDto',
              'userId',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'SubmissionResponseDto',
              'status',
            ),
            lastActivityAt: BuiltValueNullFieldError.checkNotNull(
              lastActivityAt,
              r'SubmissionResponseDto',
              'lastActivityAt',
            ),
            progressData: progressData.build(),
            startedAt: startedAt,
            submittedAt: submittedAt,
            assignment: assignment,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'progressData';
        progressData.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SubmissionResponseDto',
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
