// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_section_response_result_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SaveSectionResponseResultDto extends SaveSectionResponseResultDto {
  @override
  final SectionResponseDto sectionResponse;
  @override
  final BuiltList<QuestionResponseInputDto> savedQuestions;
  @override
  final JsonObject submissionProgress;

  factory _$SaveSectionResponseResultDto([
    void Function(SaveSectionResponseResultDtoBuilder)? updates,
  ]) => (SaveSectionResponseResultDtoBuilder()..update(updates))._build();

  _$SaveSectionResponseResultDto._({
    required this.sectionResponse,
    required this.savedQuestions,
    required this.submissionProgress,
  }) : super._();
  @override
  SaveSectionResponseResultDto rebuild(
    void Function(SaveSectionResponseResultDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SaveSectionResponseResultDtoBuilder toBuilder() =>
      SaveSectionResponseResultDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SaveSectionResponseResultDto &&
        sectionResponse == other.sectionResponse &&
        savedQuestions == other.savedQuestions &&
        submissionProgress == other.submissionProgress;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sectionResponse.hashCode);
    _$hash = $jc(_$hash, savedQuestions.hashCode);
    _$hash = $jc(_$hash, submissionProgress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SaveSectionResponseResultDto')
          ..add('sectionResponse', sectionResponse)
          ..add('savedQuestions', savedQuestions)
          ..add('submissionProgress', submissionProgress))
        .toString();
  }
}

class SaveSectionResponseResultDtoBuilder
    implements
        Builder<
          SaveSectionResponseResultDto,
          SaveSectionResponseResultDtoBuilder
        > {
  _$SaveSectionResponseResultDto? _$v;

  SectionResponseDtoBuilder? _sectionResponse;
  SectionResponseDtoBuilder get sectionResponse =>
      _$this._sectionResponse ??= SectionResponseDtoBuilder();
  set sectionResponse(SectionResponseDtoBuilder? sectionResponse) =>
      _$this._sectionResponse = sectionResponse;

  ListBuilder<QuestionResponseInputDto>? _savedQuestions;
  ListBuilder<QuestionResponseInputDto> get savedQuestions =>
      _$this._savedQuestions ??= ListBuilder<QuestionResponseInputDto>();
  set savedQuestions(ListBuilder<QuestionResponseInputDto>? savedQuestions) =>
      _$this._savedQuestions = savedQuestions;

  JsonObject? _submissionProgress;
  JsonObject? get submissionProgress => _$this._submissionProgress;
  set submissionProgress(JsonObject? submissionProgress) =>
      _$this._submissionProgress = submissionProgress;

  SaveSectionResponseResultDtoBuilder() {
    SaveSectionResponseResultDto._defaults(this);
  }

  SaveSectionResponseResultDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sectionResponse = $v.sectionResponse.toBuilder();
      _savedQuestions = $v.savedQuestions.toBuilder();
      _submissionProgress = $v.submissionProgress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SaveSectionResponseResultDto other) {
    _$v = other as _$SaveSectionResponseResultDto;
  }

  @override
  void update(void Function(SaveSectionResponseResultDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SaveSectionResponseResultDto build() => _build();

  _$SaveSectionResponseResultDto _build() {
    _$SaveSectionResponseResultDto _$result;
    try {
      _$result =
          _$v ??
          _$SaveSectionResponseResultDto._(
            sectionResponse: sectionResponse.build(),
            savedQuestions: savedQuestions.build(),
            submissionProgress: BuiltValueNullFieldError.checkNotNull(
              submissionProgress,
              r'SaveSectionResponseResultDto',
              'submissionProgress',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sectionResponse';
        sectionResponse.build();
        _$failedField = 'savedQuestions';
        savedQuestions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SaveSectionResponseResultDto',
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
