// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'missing_required_question_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MissingRequiredQuestionDto extends MissingRequiredQuestionDto {
  @override
  final String sectionKey;
  @override
  final String questionKey;
  @override
  final String questionText;

  factory _$MissingRequiredQuestionDto([
    void Function(MissingRequiredQuestionDtoBuilder)? updates,
  ]) => (MissingRequiredQuestionDtoBuilder()..update(updates))._build();

  _$MissingRequiredQuestionDto._({
    required this.sectionKey,
    required this.questionKey,
    required this.questionText,
  }) : super._();
  @override
  MissingRequiredQuestionDto rebuild(
    void Function(MissingRequiredQuestionDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MissingRequiredQuestionDtoBuilder toBuilder() =>
      MissingRequiredQuestionDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MissingRequiredQuestionDto &&
        sectionKey == other.sectionKey &&
        questionKey == other.questionKey &&
        questionText == other.questionText;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, questionKey.hashCode);
    _$hash = $jc(_$hash, questionText.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MissingRequiredQuestionDto')
          ..add('sectionKey', sectionKey)
          ..add('questionKey', questionKey)
          ..add('questionText', questionText))
        .toString();
  }
}

class MissingRequiredQuestionDtoBuilder
    implements
        Builder<MissingRequiredQuestionDto, MissingRequiredQuestionDtoBuilder> {
  _$MissingRequiredQuestionDto? _$v;

  String? _sectionKey;
  String? get sectionKey => _$this._sectionKey;
  set sectionKey(String? sectionKey) => _$this._sectionKey = sectionKey;

  String? _questionKey;
  String? get questionKey => _$this._questionKey;
  set questionKey(String? questionKey) => _$this._questionKey = questionKey;

  String? _questionText;
  String? get questionText => _$this._questionText;
  set questionText(String? questionText) => _$this._questionText = questionText;

  MissingRequiredQuestionDtoBuilder() {
    MissingRequiredQuestionDto._defaults(this);
  }

  MissingRequiredQuestionDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sectionKey = $v.sectionKey;
      _questionKey = $v.questionKey;
      _questionText = $v.questionText;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MissingRequiredQuestionDto other) {
    _$v = other as _$MissingRequiredQuestionDto;
  }

  @override
  void update(void Function(MissingRequiredQuestionDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MissingRequiredQuestionDto build() => _build();

  _$MissingRequiredQuestionDto _build() {
    final _$result =
        _$v ??
        _$MissingRequiredQuestionDto._(
          sectionKey: BuiltValueNullFieldError.checkNotNull(
            sectionKey,
            r'MissingRequiredQuestionDto',
            'sectionKey',
          ),
          questionKey: BuiltValueNullFieldError.checkNotNull(
            questionKey,
            r'MissingRequiredQuestionDto',
            'questionKey',
          ),
          questionText: BuiltValueNullFieldError.checkNotNull(
            questionText,
            r'MissingRequiredQuestionDto',
            'questionText',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
