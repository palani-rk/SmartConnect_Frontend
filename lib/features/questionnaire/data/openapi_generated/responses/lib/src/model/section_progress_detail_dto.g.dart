// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_progress_detail_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SectionProgressDetailDtoStatusEnum
_$sectionProgressDetailDtoStatusEnum_notStarted =
    const SectionProgressDetailDtoStatusEnum._('notStarted');
const SectionProgressDetailDtoStatusEnum
_$sectionProgressDetailDtoStatusEnum_inProgress =
    const SectionProgressDetailDtoStatusEnum._('inProgress');
const SectionProgressDetailDtoStatusEnum
_$sectionProgressDetailDtoStatusEnum_completed =
    const SectionProgressDetailDtoStatusEnum._('completed');

SectionProgressDetailDtoStatusEnum _$sectionProgressDetailDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'notStarted':
      return _$sectionProgressDetailDtoStatusEnum_notStarted;
    case 'inProgress':
      return _$sectionProgressDetailDtoStatusEnum_inProgress;
    case 'completed':
      return _$sectionProgressDetailDtoStatusEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SectionProgressDetailDtoStatusEnum>
_$sectionProgressDetailDtoStatusEnumValues =
    BuiltSet<SectionProgressDetailDtoStatusEnum>(
      const <SectionProgressDetailDtoStatusEnum>[
        _$sectionProgressDetailDtoStatusEnum_notStarted,
        _$sectionProgressDetailDtoStatusEnum_inProgress,
        _$sectionProgressDetailDtoStatusEnum_completed,
      ],
    );

Serializer<SectionProgressDetailDtoStatusEnum>
_$sectionProgressDetailDtoStatusEnumSerializer =
    _$SectionProgressDetailDtoStatusEnumSerializer();

class _$SectionProgressDetailDtoStatusEnumSerializer
    implements PrimitiveSerializer<SectionProgressDetailDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[SectionProgressDetailDtoStatusEnum];
  @override
  final String wireName = 'SectionProgressDetailDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    SectionProgressDetailDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SectionProgressDetailDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SectionProgressDetailDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SectionProgressDetailDto extends SectionProgressDetailDto {
  @override
  final String sectionKey;
  @override
  final String sectionTitle;
  @override
  final SectionProgressDetailDtoStatusEnum status;
  @override
  final num totalQuestions;
  @override
  final num answeredQuestions;
  @override
  final num requiredQuestions;
  @override
  final num answeredRequiredQuestions;
  @override
  final num completionPercentage;
  @override
  final bool isComplete;
  @override
  final JsonObject? startedAt;
  @override
  final JsonObject? completedAt;
  @override
  final JsonObject? estimatedTimeToComplete;

  factory _$SectionProgressDetailDto([
    void Function(SectionProgressDetailDtoBuilder)? updates,
  ]) => (SectionProgressDetailDtoBuilder()..update(updates))._build();

  _$SectionProgressDetailDto._({
    required this.sectionKey,
    required this.sectionTitle,
    required this.status,
    required this.totalQuestions,
    required this.answeredQuestions,
    required this.requiredQuestions,
    required this.answeredRequiredQuestions,
    required this.completionPercentage,
    required this.isComplete,
    this.startedAt,
    this.completedAt,
    this.estimatedTimeToComplete,
  }) : super._();
  @override
  SectionProgressDetailDto rebuild(
    void Function(SectionProgressDetailDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SectionProgressDetailDtoBuilder toBuilder() =>
      SectionProgressDetailDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionProgressDetailDto &&
        sectionKey == other.sectionKey &&
        sectionTitle == other.sectionTitle &&
        status == other.status &&
        totalQuestions == other.totalQuestions &&
        answeredQuestions == other.answeredQuestions &&
        requiredQuestions == other.requiredQuestions &&
        answeredRequiredQuestions == other.answeredRequiredQuestions &&
        completionPercentage == other.completionPercentage &&
        isComplete == other.isComplete &&
        startedAt == other.startedAt &&
        completedAt == other.completedAt &&
        estimatedTimeToComplete == other.estimatedTimeToComplete;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, sectionTitle.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, totalQuestions.hashCode);
    _$hash = $jc(_$hash, answeredQuestions.hashCode);
    _$hash = $jc(_$hash, requiredQuestions.hashCode);
    _$hash = $jc(_$hash, answeredRequiredQuestions.hashCode);
    _$hash = $jc(_$hash, completionPercentage.hashCode);
    _$hash = $jc(_$hash, isComplete.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, completedAt.hashCode);
    _$hash = $jc(_$hash, estimatedTimeToComplete.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionProgressDetailDto')
          ..add('sectionKey', sectionKey)
          ..add('sectionTitle', sectionTitle)
          ..add('status', status)
          ..add('totalQuestions', totalQuestions)
          ..add('answeredQuestions', answeredQuestions)
          ..add('requiredQuestions', requiredQuestions)
          ..add('answeredRequiredQuestions', answeredRequiredQuestions)
          ..add('completionPercentage', completionPercentage)
          ..add('isComplete', isComplete)
          ..add('startedAt', startedAt)
          ..add('completedAt', completedAt)
          ..add('estimatedTimeToComplete', estimatedTimeToComplete))
        .toString();
  }
}

class SectionProgressDetailDtoBuilder
    implements
        Builder<SectionProgressDetailDto, SectionProgressDetailDtoBuilder> {
  _$SectionProgressDetailDto? _$v;

  String? _sectionKey;
  String? get sectionKey => _$this._sectionKey;
  set sectionKey(String? sectionKey) => _$this._sectionKey = sectionKey;

  String? _sectionTitle;
  String? get sectionTitle => _$this._sectionTitle;
  set sectionTitle(String? sectionTitle) => _$this._sectionTitle = sectionTitle;

  SectionProgressDetailDtoStatusEnum? _status;
  SectionProgressDetailDtoStatusEnum? get status => _$this._status;
  set status(SectionProgressDetailDtoStatusEnum? status) =>
      _$this._status = status;

  num? _totalQuestions;
  num? get totalQuestions => _$this._totalQuestions;
  set totalQuestions(num? totalQuestions) =>
      _$this._totalQuestions = totalQuestions;

  num? _answeredQuestions;
  num? get answeredQuestions => _$this._answeredQuestions;
  set answeredQuestions(num? answeredQuestions) =>
      _$this._answeredQuestions = answeredQuestions;

  num? _requiredQuestions;
  num? get requiredQuestions => _$this._requiredQuestions;
  set requiredQuestions(num? requiredQuestions) =>
      _$this._requiredQuestions = requiredQuestions;

  num? _answeredRequiredQuestions;
  num? get answeredRequiredQuestions => _$this._answeredRequiredQuestions;
  set answeredRequiredQuestions(num? answeredRequiredQuestions) =>
      _$this._answeredRequiredQuestions = answeredRequiredQuestions;

  num? _completionPercentage;
  num? get completionPercentage => _$this._completionPercentage;
  set completionPercentage(num? completionPercentage) =>
      _$this._completionPercentage = completionPercentage;

  bool? _isComplete;
  bool? get isComplete => _$this._isComplete;
  set isComplete(bool? isComplete) => _$this._isComplete = isComplete;

  JsonObject? _startedAt;
  JsonObject? get startedAt => _$this._startedAt;
  set startedAt(JsonObject? startedAt) => _$this._startedAt = startedAt;

  JsonObject? _completedAt;
  JsonObject? get completedAt => _$this._completedAt;
  set completedAt(JsonObject? completedAt) => _$this._completedAt = completedAt;

  JsonObject? _estimatedTimeToComplete;
  JsonObject? get estimatedTimeToComplete => _$this._estimatedTimeToComplete;
  set estimatedTimeToComplete(JsonObject? estimatedTimeToComplete) =>
      _$this._estimatedTimeToComplete = estimatedTimeToComplete;

  SectionProgressDetailDtoBuilder() {
    SectionProgressDetailDto._defaults(this);
  }

  SectionProgressDetailDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sectionKey = $v.sectionKey;
      _sectionTitle = $v.sectionTitle;
      _status = $v.status;
      _totalQuestions = $v.totalQuestions;
      _answeredQuestions = $v.answeredQuestions;
      _requiredQuestions = $v.requiredQuestions;
      _answeredRequiredQuestions = $v.answeredRequiredQuestions;
      _completionPercentage = $v.completionPercentage;
      _isComplete = $v.isComplete;
      _startedAt = $v.startedAt;
      _completedAt = $v.completedAt;
      _estimatedTimeToComplete = $v.estimatedTimeToComplete;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionProgressDetailDto other) {
    _$v = other as _$SectionProgressDetailDto;
  }

  @override
  void update(void Function(SectionProgressDetailDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionProgressDetailDto build() => _build();

  _$SectionProgressDetailDto _build() {
    final _$result =
        _$v ??
        _$SectionProgressDetailDto._(
          sectionKey: BuiltValueNullFieldError.checkNotNull(
            sectionKey,
            r'SectionProgressDetailDto',
            'sectionKey',
          ),
          sectionTitle: BuiltValueNullFieldError.checkNotNull(
            sectionTitle,
            r'SectionProgressDetailDto',
            'sectionTitle',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'SectionProgressDetailDto',
            'status',
          ),
          totalQuestions: BuiltValueNullFieldError.checkNotNull(
            totalQuestions,
            r'SectionProgressDetailDto',
            'totalQuestions',
          ),
          answeredQuestions: BuiltValueNullFieldError.checkNotNull(
            answeredQuestions,
            r'SectionProgressDetailDto',
            'answeredQuestions',
          ),
          requiredQuestions: BuiltValueNullFieldError.checkNotNull(
            requiredQuestions,
            r'SectionProgressDetailDto',
            'requiredQuestions',
          ),
          answeredRequiredQuestions: BuiltValueNullFieldError.checkNotNull(
            answeredRequiredQuestions,
            r'SectionProgressDetailDto',
            'answeredRequiredQuestions',
          ),
          completionPercentage: BuiltValueNullFieldError.checkNotNull(
            completionPercentage,
            r'SectionProgressDetailDto',
            'completionPercentage',
          ),
          isComplete: BuiltValueNullFieldError.checkNotNull(
            isComplete,
            r'SectionProgressDetailDto',
            'isComplete',
          ),
          startedAt: startedAt,
          completedAt: completedAt,
          estimatedTimeToComplete: estimatedTimeToComplete,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
