// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_progress_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SectionProgressDto extends SectionProgressDto {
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

  factory _$SectionProgressDto([
    void Function(SectionProgressDtoBuilder)? updates,
  ]) => (SectionProgressDtoBuilder()..update(updates))._build();

  _$SectionProgressDto._({
    required this.totalQuestions,
    required this.answeredQuestions,
    required this.requiredQuestions,
    required this.answeredRequiredQuestions,
    required this.completionPercentage,
  }) : super._();
  @override
  SectionProgressDto rebuild(
    void Function(SectionProgressDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SectionProgressDtoBuilder toBuilder() =>
      SectionProgressDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionProgressDto &&
        totalQuestions == other.totalQuestions &&
        answeredQuestions == other.answeredQuestions &&
        requiredQuestions == other.requiredQuestions &&
        answeredRequiredQuestions == other.answeredRequiredQuestions &&
        completionPercentage == other.completionPercentage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, totalQuestions.hashCode);
    _$hash = $jc(_$hash, answeredQuestions.hashCode);
    _$hash = $jc(_$hash, requiredQuestions.hashCode);
    _$hash = $jc(_$hash, answeredRequiredQuestions.hashCode);
    _$hash = $jc(_$hash, completionPercentage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionProgressDto')
          ..add('totalQuestions', totalQuestions)
          ..add('answeredQuestions', answeredQuestions)
          ..add('requiredQuestions', requiredQuestions)
          ..add('answeredRequiredQuestions', answeredRequiredQuestions)
          ..add('completionPercentage', completionPercentage))
        .toString();
  }
}

class SectionProgressDtoBuilder
    implements Builder<SectionProgressDto, SectionProgressDtoBuilder> {
  _$SectionProgressDto? _$v;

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

  SectionProgressDtoBuilder() {
    SectionProgressDto._defaults(this);
  }

  SectionProgressDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _totalQuestions = $v.totalQuestions;
      _answeredQuestions = $v.answeredQuestions;
      _requiredQuestions = $v.requiredQuestions;
      _answeredRequiredQuestions = $v.answeredRequiredQuestions;
      _completionPercentage = $v.completionPercentage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionProgressDto other) {
    _$v = other as _$SectionProgressDto;
  }

  @override
  void update(void Function(SectionProgressDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionProgressDto build() => _build();

  _$SectionProgressDto _build() {
    final _$result =
        _$v ??
        _$SectionProgressDto._(
          totalQuestions: BuiltValueNullFieldError.checkNotNull(
            totalQuestions,
            r'SectionProgressDto',
            'totalQuestions',
          ),
          answeredQuestions: BuiltValueNullFieldError.checkNotNull(
            answeredQuestions,
            r'SectionProgressDto',
            'answeredQuestions',
          ),
          requiredQuestions: BuiltValueNullFieldError.checkNotNull(
            requiredQuestions,
            r'SectionProgressDto',
            'requiredQuestions',
          ),
          answeredRequiredQuestions: BuiltValueNullFieldError.checkNotNull(
            answeredRequiredQuestions,
            r'SectionProgressDto',
            'answeredRequiredQuestions',
          ),
          completionPercentage: BuiltValueNullFieldError.checkNotNull(
            completionPercentage,
            r'SectionProgressDto',
            'completionPercentage',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
