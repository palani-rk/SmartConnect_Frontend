import 'package:freezed_annotation/freezed_annotation.dart';

part 'assignment_settings.freezed.dart';
part 'assignment_settings.g.dart';

/// Assignment settings - matches backend AssignmentSettingsDto
@freezed
class AssignmentSettings with _$AssignmentSettings {
  const factory AssignmentSettings({
    List<String>? hiddenSections,
    Map<String, bool>? requiredOverrides,
    Map<String, dynamic>? customValidation,
  }) = _AssignmentSettings;

  factory AssignmentSettings.fromJson(Map<String, dynamic> json) =>
      _$AssignmentSettingsFromJson(json);
}
