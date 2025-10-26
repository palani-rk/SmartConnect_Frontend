// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_data_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProgressDataDto extends ProgressDataDto {
  @override
  final num totalSections;
  @override
  final num completedSections;
  @override
  final num totalQuestions;
  @override
  final num answeredQuestions;
  @override
  final num overallProgress;
  @override
  final BuiltList<SectionProgressDetailDto> sectionProgress;
  @override
  final num? estimatedTimeRemaining;
  @override
  final num? averageTimePerSection;
  @override
  final num? totalTimeSpent;

  factory _$ProgressDataDto([void Function(ProgressDataDtoBuilder)? updates]) =>
      (ProgressDataDtoBuilder()..update(updates))._build();

  _$ProgressDataDto._({
    required this.totalSections,
    required this.completedSections,
    required this.totalQuestions,
    required this.answeredQuestions,
    required this.overallProgress,
    required this.sectionProgress,
    this.estimatedTimeRemaining,
    this.averageTimePerSection,
    this.totalTimeSpent,
  }) : super._();
  @override
  ProgressDataDto rebuild(void Function(ProgressDataDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProgressDataDtoBuilder toBuilder() => ProgressDataDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProgressDataDto &&
        totalSections == other.totalSections &&
        completedSections == other.completedSections &&
        totalQuestions == other.totalQuestions &&
        answeredQuestions == other.answeredQuestions &&
        overallProgress == other.overallProgress &&
        sectionProgress == other.sectionProgress &&
        estimatedTimeRemaining == other.estimatedTimeRemaining &&
        averageTimePerSection == other.averageTimePerSection &&
        totalTimeSpent == other.totalTimeSpent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, totalSections.hashCode);
    _$hash = $jc(_$hash, completedSections.hashCode);
    _$hash = $jc(_$hash, totalQuestions.hashCode);
    _$hash = $jc(_$hash, answeredQuestions.hashCode);
    _$hash = $jc(_$hash, overallProgress.hashCode);
    _$hash = $jc(_$hash, sectionProgress.hashCode);
    _$hash = $jc(_$hash, estimatedTimeRemaining.hashCode);
    _$hash = $jc(_$hash, averageTimePerSection.hashCode);
    _$hash = $jc(_$hash, totalTimeSpent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProgressDataDto')
          ..add('totalSections', totalSections)
          ..add('completedSections', completedSections)
          ..add('totalQuestions', totalQuestions)
          ..add('answeredQuestions', answeredQuestions)
          ..add('overallProgress', overallProgress)
          ..add('sectionProgress', sectionProgress)
          ..add('estimatedTimeRemaining', estimatedTimeRemaining)
          ..add('averageTimePerSection', averageTimePerSection)
          ..add('totalTimeSpent', totalTimeSpent))
        .toString();
  }
}

class ProgressDataDtoBuilder
    implements Builder<ProgressDataDto, ProgressDataDtoBuilder> {
  _$ProgressDataDto? _$v;

  num? _totalSections;
  num? get totalSections => _$this._totalSections;
  set totalSections(num? totalSections) =>
      _$this._totalSections = totalSections;

  num? _completedSections;
  num? get completedSections => _$this._completedSections;
  set completedSections(num? completedSections) =>
      _$this._completedSections = completedSections;

  num? _totalQuestions;
  num? get totalQuestions => _$this._totalQuestions;
  set totalQuestions(num? totalQuestions) =>
      _$this._totalQuestions = totalQuestions;

  num? _answeredQuestions;
  num? get answeredQuestions => _$this._answeredQuestions;
  set answeredQuestions(num? answeredQuestions) =>
      _$this._answeredQuestions = answeredQuestions;

  num? _overallProgress;
  num? get overallProgress => _$this._overallProgress;
  set overallProgress(num? overallProgress) =>
      _$this._overallProgress = overallProgress;

  ListBuilder<SectionProgressDetailDto>? _sectionProgress;
  ListBuilder<SectionProgressDetailDto> get sectionProgress =>
      _$this._sectionProgress ??= ListBuilder<SectionProgressDetailDto>();
  set sectionProgress(ListBuilder<SectionProgressDetailDto>? sectionProgress) =>
      _$this._sectionProgress = sectionProgress;

  num? _estimatedTimeRemaining;
  num? get estimatedTimeRemaining => _$this._estimatedTimeRemaining;
  set estimatedTimeRemaining(num? estimatedTimeRemaining) =>
      _$this._estimatedTimeRemaining = estimatedTimeRemaining;

  num? _averageTimePerSection;
  num? get averageTimePerSection => _$this._averageTimePerSection;
  set averageTimePerSection(num? averageTimePerSection) =>
      _$this._averageTimePerSection = averageTimePerSection;

  num? _totalTimeSpent;
  num? get totalTimeSpent => _$this._totalTimeSpent;
  set totalTimeSpent(num? totalTimeSpent) =>
      _$this._totalTimeSpent = totalTimeSpent;

  ProgressDataDtoBuilder() {
    ProgressDataDto._defaults(this);
  }

  ProgressDataDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _totalSections = $v.totalSections;
      _completedSections = $v.completedSections;
      _totalQuestions = $v.totalQuestions;
      _answeredQuestions = $v.answeredQuestions;
      _overallProgress = $v.overallProgress;
      _sectionProgress = $v.sectionProgress.toBuilder();
      _estimatedTimeRemaining = $v.estimatedTimeRemaining;
      _averageTimePerSection = $v.averageTimePerSection;
      _totalTimeSpent = $v.totalTimeSpent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProgressDataDto other) {
    _$v = other as _$ProgressDataDto;
  }

  @override
  void update(void Function(ProgressDataDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProgressDataDto build() => _build();

  _$ProgressDataDto _build() {
    _$ProgressDataDto _$result;
    try {
      _$result =
          _$v ??
          _$ProgressDataDto._(
            totalSections: BuiltValueNullFieldError.checkNotNull(
              totalSections,
              r'ProgressDataDto',
              'totalSections',
            ),
            completedSections: BuiltValueNullFieldError.checkNotNull(
              completedSections,
              r'ProgressDataDto',
              'completedSections',
            ),
            totalQuestions: BuiltValueNullFieldError.checkNotNull(
              totalQuestions,
              r'ProgressDataDto',
              'totalQuestions',
            ),
            answeredQuestions: BuiltValueNullFieldError.checkNotNull(
              answeredQuestions,
              r'ProgressDataDto',
              'answeredQuestions',
            ),
            overallProgress: BuiltValueNullFieldError.checkNotNull(
              overallProgress,
              r'ProgressDataDto',
              'overallProgress',
            ),
            sectionProgress: sectionProgress.build(),
            estimatedTimeRemaining: estimatedTimeRemaining,
            averageTimePerSection: averageTimePerSection,
            totalTimeSpent: totalTimeSpent,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sectionProgress';
        sectionProgress.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProgressDataDto',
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
