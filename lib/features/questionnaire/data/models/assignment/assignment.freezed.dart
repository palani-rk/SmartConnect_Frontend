// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assignment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TemplateAssignment _$TemplateAssignmentFromJson(Map<String, dynamic> json) {
  return _TemplateAssignment.fromJson(json);
}

/// @nodoc
mixin _$TemplateAssignment {
  String get id => throw _privateConstructorUsedError;
  String get organizationId => throw _privateConstructorUsedError;
  String get templateId => throw _privateConstructorUsedError;
  String get channelId => throw _privateConstructorUsedError;
  String get assignedBy => throw _privateConstructorUsedError;
  AssignmentStatus get status => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String? get customInstructions => throw _privateConstructorUsedError;
  String? get customTitle => throw _privateConstructorUsedError;
  bool get allowPartialSubmissions => throw _privateConstructorUsedError;
  bool get allowResponseEditing => throw _privateConstructorUsedError;
  int get maxResponsesPerUser => throw _privateConstructorUsedError;
  AssignmentSettings? get assignmentSettings =>
      throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  Template? get template => throw _privateConstructorUsedError;
  SubmissionStats? get submissionStats => throw _privateConstructorUsedError;

  /// Serializes this TemplateAssignment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateAssignmentCopyWith<TemplateAssignment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateAssignmentCopyWith<$Res> {
  factory $TemplateAssignmentCopyWith(
          TemplateAssignment value, $Res Function(TemplateAssignment) then) =
      _$TemplateAssignmentCopyWithImpl<$Res, TemplateAssignment>;
  @useResult
  $Res call(
      {String id,
      String organizationId,
      String templateId,
      String channelId,
      String assignedBy,
      AssignmentStatus status,
      DateTime? dueDate,
      String? customInstructions,
      String? customTitle,
      bool allowPartialSubmissions,
      bool allowResponseEditing,
      int maxResponsesPerUser,
      AssignmentSettings? assignmentSettings,
      DateTime createdAt,
      DateTime updatedAt,
      Template? template,
      SubmissionStats? submissionStats});

  $AssignmentSettingsCopyWith<$Res>? get assignmentSettings;
  $TemplateCopyWith<$Res>? get template;
  $SubmissionStatsCopyWith<$Res>? get submissionStats;
}

/// @nodoc
class _$TemplateAssignmentCopyWithImpl<$Res, $Val extends TemplateAssignment>
    implements $TemplateAssignmentCopyWith<$Res> {
  _$TemplateAssignmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? organizationId = null,
    Object? templateId = null,
    Object? channelId = null,
    Object? assignedBy = null,
    Object? status = null,
    Object? dueDate = freezed,
    Object? customInstructions = freezed,
    Object? customTitle = freezed,
    Object? allowPartialSubmissions = null,
    Object? allowResponseEditing = null,
    Object? maxResponsesPerUser = null,
    Object? assignmentSettings = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? template = freezed,
    Object? submissionStats = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _value.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      templateId: null == templateId
          ? _value.templateId
          : templateId // ignore: cast_nullable_to_non_nullable
              as String,
      channelId: null == channelId
          ? _value.channelId
          : channelId // ignore: cast_nullable_to_non_nullable
              as String,
      assignedBy: null == assignedBy
          ? _value.assignedBy
          : assignedBy // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AssignmentStatus,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customInstructions: freezed == customInstructions
          ? _value.customInstructions
          : customInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      customTitle: freezed == customTitle
          ? _value.customTitle
          : customTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      allowPartialSubmissions: null == allowPartialSubmissions
          ? _value.allowPartialSubmissions
          : allowPartialSubmissions // ignore: cast_nullable_to_non_nullable
              as bool,
      allowResponseEditing: null == allowResponseEditing
          ? _value.allowResponseEditing
          : allowResponseEditing // ignore: cast_nullable_to_non_nullable
              as bool,
      maxResponsesPerUser: null == maxResponsesPerUser
          ? _value.maxResponsesPerUser
          : maxResponsesPerUser // ignore: cast_nullable_to_non_nullable
              as int,
      assignmentSettings: freezed == assignmentSettings
          ? _value.assignmentSettings
          : assignmentSettings // ignore: cast_nullable_to_non_nullable
              as AssignmentSettings?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      template: freezed == template
          ? _value.template
          : template // ignore: cast_nullable_to_non_nullable
              as Template?,
      submissionStats: freezed == submissionStats
          ? _value.submissionStats
          : submissionStats // ignore: cast_nullable_to_non_nullable
              as SubmissionStats?,
    ) as $Val);
  }

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssignmentSettingsCopyWith<$Res>? get assignmentSettings {
    if (_value.assignmentSettings == null) {
      return null;
    }

    return $AssignmentSettingsCopyWith<$Res>(_value.assignmentSettings!,
        (value) {
      return _then(_value.copyWith(assignmentSettings: value) as $Val);
    });
  }

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TemplateCopyWith<$Res>? get template {
    if (_value.template == null) {
      return null;
    }

    return $TemplateCopyWith<$Res>(_value.template!, (value) {
      return _then(_value.copyWith(template: value) as $Val);
    });
  }

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubmissionStatsCopyWith<$Res>? get submissionStats {
    if (_value.submissionStats == null) {
      return null;
    }

    return $SubmissionStatsCopyWith<$Res>(_value.submissionStats!, (value) {
      return _then(_value.copyWith(submissionStats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TemplateAssignmentImplCopyWith<$Res>
    implements $TemplateAssignmentCopyWith<$Res> {
  factory _$$TemplateAssignmentImplCopyWith(_$TemplateAssignmentImpl value,
          $Res Function(_$TemplateAssignmentImpl) then) =
      __$$TemplateAssignmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String organizationId,
      String templateId,
      String channelId,
      String assignedBy,
      AssignmentStatus status,
      DateTime? dueDate,
      String? customInstructions,
      String? customTitle,
      bool allowPartialSubmissions,
      bool allowResponseEditing,
      int maxResponsesPerUser,
      AssignmentSettings? assignmentSettings,
      DateTime createdAt,
      DateTime updatedAt,
      Template? template,
      SubmissionStats? submissionStats});

  @override
  $AssignmentSettingsCopyWith<$Res>? get assignmentSettings;
  @override
  $TemplateCopyWith<$Res>? get template;
  @override
  $SubmissionStatsCopyWith<$Res>? get submissionStats;
}

/// @nodoc
class __$$TemplateAssignmentImplCopyWithImpl<$Res>
    extends _$TemplateAssignmentCopyWithImpl<$Res, _$TemplateAssignmentImpl>
    implements _$$TemplateAssignmentImplCopyWith<$Res> {
  __$$TemplateAssignmentImplCopyWithImpl(_$TemplateAssignmentImpl _value,
      $Res Function(_$TemplateAssignmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? organizationId = null,
    Object? templateId = null,
    Object? channelId = null,
    Object? assignedBy = null,
    Object? status = null,
    Object? dueDate = freezed,
    Object? customInstructions = freezed,
    Object? customTitle = freezed,
    Object? allowPartialSubmissions = null,
    Object? allowResponseEditing = null,
    Object? maxResponsesPerUser = null,
    Object? assignmentSettings = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? template = freezed,
    Object? submissionStats = freezed,
  }) {
    return _then(_$TemplateAssignmentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      organizationId: null == organizationId
          ? _value.organizationId
          : organizationId // ignore: cast_nullable_to_non_nullable
              as String,
      templateId: null == templateId
          ? _value.templateId
          : templateId // ignore: cast_nullable_to_non_nullable
              as String,
      channelId: null == channelId
          ? _value.channelId
          : channelId // ignore: cast_nullable_to_non_nullable
              as String,
      assignedBy: null == assignedBy
          ? _value.assignedBy
          : assignedBy // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AssignmentStatus,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customInstructions: freezed == customInstructions
          ? _value.customInstructions
          : customInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      customTitle: freezed == customTitle
          ? _value.customTitle
          : customTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      allowPartialSubmissions: null == allowPartialSubmissions
          ? _value.allowPartialSubmissions
          : allowPartialSubmissions // ignore: cast_nullable_to_non_nullable
              as bool,
      allowResponseEditing: null == allowResponseEditing
          ? _value.allowResponseEditing
          : allowResponseEditing // ignore: cast_nullable_to_non_nullable
              as bool,
      maxResponsesPerUser: null == maxResponsesPerUser
          ? _value.maxResponsesPerUser
          : maxResponsesPerUser // ignore: cast_nullable_to_non_nullable
              as int,
      assignmentSettings: freezed == assignmentSettings
          ? _value.assignmentSettings
          : assignmentSettings // ignore: cast_nullable_to_non_nullable
              as AssignmentSettings?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      template: freezed == template
          ? _value.template
          : template // ignore: cast_nullable_to_non_nullable
              as Template?,
      submissionStats: freezed == submissionStats
          ? _value.submissionStats
          : submissionStats // ignore: cast_nullable_to_non_nullable
              as SubmissionStats?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplateAssignmentImpl implements _TemplateAssignment {
  const _$TemplateAssignmentImpl(
      {required this.id,
      required this.organizationId,
      required this.templateId,
      required this.channelId,
      required this.assignedBy,
      required this.status,
      this.dueDate,
      this.customInstructions,
      this.customTitle,
      this.allowPartialSubmissions = true,
      this.allowResponseEditing = true,
      this.maxResponsesPerUser = 1,
      this.assignmentSettings,
      required this.createdAt,
      required this.updatedAt,
      this.template,
      this.submissionStats});

  factory _$TemplateAssignmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateAssignmentImplFromJson(json);

  @override
  final String id;
  @override
  final String organizationId;
  @override
  final String templateId;
  @override
  final String channelId;
  @override
  final String assignedBy;
  @override
  final AssignmentStatus status;
  @override
  final DateTime? dueDate;
  @override
  final String? customInstructions;
  @override
  final String? customTitle;
  @override
  @JsonKey()
  final bool allowPartialSubmissions;
  @override
  @JsonKey()
  final bool allowResponseEditing;
  @override
  @JsonKey()
  final int maxResponsesPerUser;
  @override
  final AssignmentSettings? assignmentSettings;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final Template? template;
  @override
  final SubmissionStats? submissionStats;

  @override
  String toString() {
    return 'TemplateAssignment(id: $id, organizationId: $organizationId, templateId: $templateId, channelId: $channelId, assignedBy: $assignedBy, status: $status, dueDate: $dueDate, customInstructions: $customInstructions, customTitle: $customTitle, allowPartialSubmissions: $allowPartialSubmissions, allowResponseEditing: $allowResponseEditing, maxResponsesPerUser: $maxResponsesPerUser, assignmentSettings: $assignmentSettings, createdAt: $createdAt, updatedAt: $updatedAt, template: $template, submissionStats: $submissionStats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateAssignmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.organizationId, organizationId) ||
                other.organizationId == organizationId) &&
            (identical(other.templateId, templateId) ||
                other.templateId == templateId) &&
            (identical(other.channelId, channelId) ||
                other.channelId == channelId) &&
            (identical(other.assignedBy, assignedBy) ||
                other.assignedBy == assignedBy) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.customInstructions, customInstructions) ||
                other.customInstructions == customInstructions) &&
            (identical(other.customTitle, customTitle) ||
                other.customTitle == customTitle) &&
            (identical(
                    other.allowPartialSubmissions, allowPartialSubmissions) ||
                other.allowPartialSubmissions == allowPartialSubmissions) &&
            (identical(other.allowResponseEditing, allowResponseEditing) ||
                other.allowResponseEditing == allowResponseEditing) &&
            (identical(other.maxResponsesPerUser, maxResponsesPerUser) ||
                other.maxResponsesPerUser == maxResponsesPerUser) &&
            (identical(other.assignmentSettings, assignmentSettings) ||
                other.assignmentSettings == assignmentSettings) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.template, template) ||
                other.template == template) &&
            (identical(other.submissionStats, submissionStats) ||
                other.submissionStats == submissionStats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      organizationId,
      templateId,
      channelId,
      assignedBy,
      status,
      dueDate,
      customInstructions,
      customTitle,
      allowPartialSubmissions,
      allowResponseEditing,
      maxResponsesPerUser,
      assignmentSettings,
      createdAt,
      updatedAt,
      template,
      submissionStats);

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateAssignmentImplCopyWith<_$TemplateAssignmentImpl> get copyWith =>
      __$$TemplateAssignmentImplCopyWithImpl<_$TemplateAssignmentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateAssignmentImplToJson(
      this,
    );
  }
}

abstract class _TemplateAssignment implements TemplateAssignment {
  const factory _TemplateAssignment(
      {required final String id,
      required final String organizationId,
      required final String templateId,
      required final String channelId,
      required final String assignedBy,
      required final AssignmentStatus status,
      final DateTime? dueDate,
      final String? customInstructions,
      final String? customTitle,
      final bool allowPartialSubmissions,
      final bool allowResponseEditing,
      final int maxResponsesPerUser,
      final AssignmentSettings? assignmentSettings,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      final Template? template,
      final SubmissionStats? submissionStats}) = _$TemplateAssignmentImpl;

  factory _TemplateAssignment.fromJson(Map<String, dynamic> json) =
      _$TemplateAssignmentImpl.fromJson;

  @override
  String get id;
  @override
  String get organizationId;
  @override
  String get templateId;
  @override
  String get channelId;
  @override
  String get assignedBy;
  @override
  AssignmentStatus get status;
  @override
  DateTime? get dueDate;
  @override
  String? get customInstructions;
  @override
  String? get customTitle;
  @override
  bool get allowPartialSubmissions;
  @override
  bool get allowResponseEditing;
  @override
  int get maxResponsesPerUser;
  @override
  AssignmentSettings? get assignmentSettings;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  Template? get template;
  @override
  SubmissionStats? get submissionStats;

  /// Create a copy of TemplateAssignment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateAssignmentImplCopyWith<_$TemplateAssignmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
