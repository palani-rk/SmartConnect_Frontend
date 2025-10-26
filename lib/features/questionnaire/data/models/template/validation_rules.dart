import 'package:freezed_annotation/freezed_annotation.dart';

part 'validation_rules.freezed.dart';
part 'validation_rules.g.dart';

/// Validation rules for question inputs - matches backend ValidationRules
@freezed
class ValidationRules with _$ValidationRules {
  const factory ValidationRules({
    int? minLength,
    int? maxLength,
    String? pattern,
    num? minValue,
    num? maxValue,
    List<String>? allowedFileTypes,
    int? maxFileSize,
  }) = _ValidationRules;

  factory ValidationRules.fromJson(Map<String, dynamic> json) =>
      _$ValidationRulesFromJson(json);
}
