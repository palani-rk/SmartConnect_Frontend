// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incomplete_submission_error_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IncompleteSubmissionErrorDto extends IncompleteSubmissionErrorDto {
  @override
  final String error;
  @override
  final String message;
  @override
  final BuiltList<MissingRequiredQuestionDto> missingRequired;

  factory _$IncompleteSubmissionErrorDto([
    void Function(IncompleteSubmissionErrorDtoBuilder)? updates,
  ]) => (IncompleteSubmissionErrorDtoBuilder()..update(updates))._build();

  _$IncompleteSubmissionErrorDto._({
    required this.error,
    required this.message,
    required this.missingRequired,
  }) : super._();
  @override
  IncompleteSubmissionErrorDto rebuild(
    void Function(IncompleteSubmissionErrorDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncompleteSubmissionErrorDtoBuilder toBuilder() =>
      IncompleteSubmissionErrorDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncompleteSubmissionErrorDto &&
        error == other.error &&
        message == other.message &&
        missingRequired == other.missingRequired;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, missingRequired.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncompleteSubmissionErrorDto')
          ..add('error', error)
          ..add('message', message)
          ..add('missingRequired', missingRequired))
        .toString();
  }
}

class IncompleteSubmissionErrorDtoBuilder
    implements
        Builder<
          IncompleteSubmissionErrorDto,
          IncompleteSubmissionErrorDtoBuilder
        > {
  _$IncompleteSubmissionErrorDto? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ListBuilder<MissingRequiredQuestionDto>? _missingRequired;
  ListBuilder<MissingRequiredQuestionDto> get missingRequired =>
      _$this._missingRequired ??= ListBuilder<MissingRequiredQuestionDto>();
  set missingRequired(
    ListBuilder<MissingRequiredQuestionDto>? missingRequired,
  ) => _$this._missingRequired = missingRequired;

  IncompleteSubmissionErrorDtoBuilder() {
    IncompleteSubmissionErrorDto._defaults(this);
  }

  IncompleteSubmissionErrorDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _message = $v.message;
      _missingRequired = $v.missingRequired.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncompleteSubmissionErrorDto other) {
    _$v = other as _$IncompleteSubmissionErrorDto;
  }

  @override
  void update(void Function(IncompleteSubmissionErrorDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncompleteSubmissionErrorDto build() => _build();

  _$IncompleteSubmissionErrorDto _build() {
    _$IncompleteSubmissionErrorDto _$result;
    try {
      _$result =
          _$v ??
          _$IncompleteSubmissionErrorDto._(
            error: BuiltValueNullFieldError.checkNotNull(
              error,
              r'IncompleteSubmissionErrorDto',
              'error',
            ),
            message: BuiltValueNullFieldError.checkNotNull(
              message,
              r'IncompleteSubmissionErrorDto',
              'message',
            ),
            missingRequired: missingRequired.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingRequired';
        missingRequired.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncompleteSubmissionErrorDto',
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
