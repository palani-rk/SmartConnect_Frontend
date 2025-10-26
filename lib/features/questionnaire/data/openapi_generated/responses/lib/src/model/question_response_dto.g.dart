// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuestionResponseDto extends QuestionResponseDto {
  @override
  final String id;
  @override
  final String questionKey;
  @override
  final String sectionKey;
  @override
  final JsonObject responseValue;
  @override
  final DateTime answeredAt;
  @override
  final DateTime updatedAt;
  @override
  final JsonObject? responseMetadata;

  factory _$QuestionResponseDto([
    void Function(QuestionResponseDtoBuilder)? updates,
  ]) => (QuestionResponseDtoBuilder()..update(updates))._build();

  _$QuestionResponseDto._({
    required this.id,
    required this.questionKey,
    required this.sectionKey,
    required this.responseValue,
    required this.answeredAt,
    required this.updatedAt,
    this.responseMetadata,
  }) : super._();
  @override
  QuestionResponseDto rebuild(
    void Function(QuestionResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuestionResponseDtoBuilder toBuilder() =>
      QuestionResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuestionResponseDto &&
        id == other.id &&
        questionKey == other.questionKey &&
        sectionKey == other.sectionKey &&
        responseValue == other.responseValue &&
        answeredAt == other.answeredAt &&
        updatedAt == other.updatedAt &&
        responseMetadata == other.responseMetadata;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, questionKey.hashCode);
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, responseValue.hashCode);
    _$hash = $jc(_$hash, answeredAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, responseMetadata.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuestionResponseDto')
          ..add('id', id)
          ..add('questionKey', questionKey)
          ..add('sectionKey', sectionKey)
          ..add('responseValue', responseValue)
          ..add('answeredAt', answeredAt)
          ..add('updatedAt', updatedAt)
          ..add('responseMetadata', responseMetadata))
        .toString();
  }
}

class QuestionResponseDtoBuilder
    implements Builder<QuestionResponseDto, QuestionResponseDtoBuilder> {
  _$QuestionResponseDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  DateTime? _answeredAt;
  DateTime? get answeredAt => _$this._answeredAt;
  set answeredAt(DateTime? answeredAt) => _$this._answeredAt = answeredAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  JsonObject? _responseMetadata;
  JsonObject? get responseMetadata => _$this._responseMetadata;
  set responseMetadata(JsonObject? responseMetadata) =>
      _$this._responseMetadata = responseMetadata;

  QuestionResponseDtoBuilder() {
    QuestionResponseDto._defaults(this);
  }

  QuestionResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _questionKey = $v.questionKey;
      _sectionKey = $v.sectionKey;
      _responseValue = $v.responseValue;
      _answeredAt = $v.answeredAt;
      _updatedAt = $v.updatedAt;
      _responseMetadata = $v.responseMetadata;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuestionResponseDto other) {
    _$v = other as _$QuestionResponseDto;
  }

  @override
  void update(void Function(QuestionResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuestionResponseDto build() => _build();

  _$QuestionResponseDto _build() {
    final _$result =
        _$v ??
        _$QuestionResponseDto._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'QuestionResponseDto',
            'id',
          ),
          questionKey: BuiltValueNullFieldError.checkNotNull(
            questionKey,
            r'QuestionResponseDto',
            'questionKey',
          ),
          sectionKey: BuiltValueNullFieldError.checkNotNull(
            sectionKey,
            r'QuestionResponseDto',
            'sectionKey',
          ),
          responseValue: BuiltValueNullFieldError.checkNotNull(
            responseValue,
            r'QuestionResponseDto',
            'responseValue',
          ),
          answeredAt: BuiltValueNullFieldError.checkNotNull(
            answeredAt,
            r'QuestionResponseDto',
            'answeredAt',
          ),
          updatedAt: BuiltValueNullFieldError.checkNotNull(
            updatedAt,
            r'QuestionResponseDto',
            'updatedAt',
          ),
          responseMetadata: responseMetadata,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
