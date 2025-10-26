// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_response_input_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionResponseInputDto extends QuestionResponseInputDto {
  @override
  final String questionKey;
  @override
  final JsonObject value;
  @override
  final JsonObject? metadata;

  factory _$QuestionResponseInputDto([
    void Function(QuestionResponseInputDtoBuilder)? updates,
  ]) => (QuestionResponseInputDtoBuilder()..update(updates))._build();

  _$QuestionResponseInputDto._({
    required this.questionKey,
    required this.value,
    this.metadata,
  }) : super._();
  @override
  QuestionResponseInputDto rebuild(
    void Function(QuestionResponseInputDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuestionResponseInputDtoBuilder toBuilder() =>
      QuestionResponseInputDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionResponseInputDto &&
        questionKey == other.questionKey &&
        value == other.value &&
        metadata == other.metadata;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, questionKey.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, metadata.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuestionResponseInputDto')
          ..add('questionKey', questionKey)
          ..add('value', value)
          ..add('metadata', metadata))
        .toString();
  }
}

class QuestionResponseInputDtoBuilder
    implements
        Builder<QuestionResponseInputDto, QuestionResponseInputDtoBuilder> {
  _$QuestionResponseInputDto? _$v;

  String? _questionKey;
  String? get questionKey => _$this._questionKey;
  set questionKey(String? questionKey) => _$this._questionKey = questionKey;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  JsonObject? _metadata;
  JsonObject? get metadata => _$this._metadata;
  set metadata(JsonObject? metadata) => _$this._metadata = metadata;

  QuestionResponseInputDtoBuilder() {
    QuestionResponseInputDto._defaults(this);
  }

  QuestionResponseInputDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _questionKey = $v.questionKey;
      _value = $v.value;
      _metadata = $v.metadata;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionResponseInputDto other) {
    _$v = other as _$QuestionResponseInputDto;
  }

  @override
  void update(void Function(QuestionResponseInputDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionResponseInputDto build() => _build();

  _$QuestionResponseInputDto _build() {
    final _$result =
        _$v ??
        _$QuestionResponseInputDto._(
          questionKey: BuiltValueNullFieldError.checkNotNull(
            questionKey,
            r'QuestionResponseInputDto',
            'questionKey',
          ),
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'QuestionResponseInputDto',
            'value',
          ),
          metadata: metadata,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
