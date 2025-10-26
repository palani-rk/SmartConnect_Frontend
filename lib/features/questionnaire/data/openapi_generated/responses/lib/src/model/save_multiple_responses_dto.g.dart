// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_multiple_responses_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SaveMultipleResponsesDto extends SaveMultipleResponsesDto {
  @override
  final BuiltList<SaveQuestionResponseDto> responses;
  @override
  final String? sectionKey;
  @override
  final bool? autoSave;

  factory _$SaveMultipleResponsesDto([
    void Function(SaveMultipleResponsesDtoBuilder)? updates,
  ]) => (SaveMultipleResponsesDtoBuilder()..update(updates))._build();

  _$SaveMultipleResponsesDto._({
    required this.responses,
    this.sectionKey,
    this.autoSave,
  }) : super._();
  @override
  SaveMultipleResponsesDto rebuild(
    void Function(SaveMultipleResponsesDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SaveMultipleResponsesDtoBuilder toBuilder() =>
      SaveMultipleResponsesDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SaveMultipleResponsesDto &&
        responses == other.responses &&
        sectionKey == other.sectionKey &&
        autoSave == other.autoSave;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, responses.hashCode);
    _$hash = $jc(_$hash, sectionKey.hashCode);
    _$hash = $jc(_$hash, autoSave.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SaveMultipleResponsesDto')
          ..add('responses', responses)
          ..add('sectionKey', sectionKey)
          ..add('autoSave', autoSave))
        .toString();
  }
}

class SaveMultipleResponsesDtoBuilder
    implements
        Builder<SaveMultipleResponsesDto, SaveMultipleResponsesDtoBuilder> {
  _$SaveMultipleResponsesDto? _$v;

  ListBuilder<SaveQuestionResponseDto>? _responses;
  ListBuilder<SaveQuestionResponseDto> get responses =>
      _$this._responses ??= ListBuilder<SaveQuestionResponseDto>();
  set responses(ListBuilder<SaveQuestionResponseDto>? responses) =>
      _$this._responses = responses;

  String? _sectionKey;
  String? get sectionKey => _$this._sectionKey;
  set sectionKey(String? sectionKey) => _$this._sectionKey = sectionKey;

  bool? _autoSave;
  bool? get autoSave => _$this._autoSave;
  set autoSave(bool? autoSave) => _$this._autoSave = autoSave;

  SaveMultipleResponsesDtoBuilder() {
    SaveMultipleResponsesDto._defaults(this);
  }

  SaveMultipleResponsesDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _responses = $v.responses.toBuilder();
      _sectionKey = $v.sectionKey;
      _autoSave = $v.autoSave;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SaveMultipleResponsesDto other) {
    _$v = other as _$SaveMultipleResponsesDto;
  }

  @override
  void update(void Function(SaveMultipleResponsesDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SaveMultipleResponsesDto build() => _build();

  _$SaveMultipleResponsesDto _build() {
    _$SaveMultipleResponsesDto _$result;
    try {
      _$result =
          _$v ??
          _$SaveMultipleResponsesDto._(
            responses: responses.build(),
            sectionKey: sectionKey,
            autoSave: autoSave,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'responses';
        responses.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SaveMultipleResponsesDto',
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
