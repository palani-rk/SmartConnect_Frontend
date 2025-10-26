// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_question_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SaveQuestionResponseDto extends SaveQuestionResponseDto {
  @override
  final String questionKey;
  @override
  final String sectionKey;
  @override
  final JsonObject responseValue;
  @override
  final JsonObject? responseMetadata;

  factory _$SaveQuestionResponseDto([
    void Function(SaveQuestionResponseDtoBuilder)? updates,
  ]) => (SaveQuestionResponseDtoBuilder()..update(updates))._build();

  _$SaveQuestionResponseDto._({
    required this.questionKey,
    required this.sectionKey,
    required this.responseValue,
    this.responseMetadata,
  }) : super._();
  @override
  SaveQuestionResponseDto rebuild(
    void Function(SaveQuestionResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SaveQuestionResponseDtoBuilder toBuilder() =>
      SaveQuestionResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SaveQuestionResponseDto &&
        questionKey == other.questionKey &&
        sectionKey == other.sectionKey &&
        responseValue == other.responseValue &&
        responseMetadata == other.responseMetadata;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, questionKey.hashCode);
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, responseValue.hashCode);
    _$hash = $jc(_$hash, responseMetadata.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SaveQuestionResponseDto')
          ..add('questionKey', questionKey)
          ..add('sectionKey', sectionKey)
          ..add('responseValue', responseValue)
          ..add('responseMetadata', responseMetadata))
        .toString();
  }
}

class SaveQuestionResponseDtoBuilder
    implements
        Builder<SaveQuestionResponseDto, SaveQuestionResponseDtoBuilder> {
  _$SaveQuestionResponseDto? _$v;

  String? _questionKey;
  String? get questionKey => _$this._questionKey;
  set questionKey(String? questionKey) => _$this._questionKey = questionKey;

  String? _sectionKey;
  String? get sectionKey => _$this._sectionKey;
  set sectionKey(String? sectionKey) => _$this._sectionKey = sectionKey;

  JsonObject? _responseValue;
  JsonObject? get responseValue => _$this._responseValue;
  set responseValue(JsonObject? responseValue) =>
      _$this._responseValue = responseValue;

  JsonObject? _responseMetadata;
  JsonObject? get responseMetadata => _$this._responseMetadata;
  set responseMetadata(JsonObject? responseMetadata) =>
      _$this._responseMetadata = responseMetadata;

  SaveQuestionResponseDtoBuilder() {
    SaveQuestionResponseDto._defaults(this);
  }

  SaveQuestionResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _questionKey = $v.questionKey;
      _sectionKey = $v.sectionKey;
      _responseValue = $v.responseValue;
      _responseMetadata = $v.responseMetadata;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SaveQuestionResponseDto other) {
    _$v = other as _$SaveQuestionResponseDto;
  }

  @override
  void update(void Function(SaveQuestionResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SaveQuestionResponseDto build() => _build();

  _$SaveQuestionResponseDto _build() {
    final _$result =
        _$v ??
        _$SaveQuestionResponseDto._(
          questionKey: BuiltValueNullFieldError.checkNotNull(
            questionKey,
            r'SaveQuestionResponseDto',
            'questionKey',
          ),
          sectionKey: BuiltValueNullFieldError.checkNotNull(
            sectionKey,
            r'SaveQuestionResponseDto',
            'sectionKey',
          ),
          responseValue: BuiltValueNullFieldError.checkNotNull(
            responseValue,
            r'SaveQuestionResponseDto',
            'responseValue',
          ),
          responseMetadata: responseMetadata,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
