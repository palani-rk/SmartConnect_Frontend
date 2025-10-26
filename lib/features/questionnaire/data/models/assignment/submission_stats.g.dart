// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmissionStatsImpl _$$SubmissionStatsImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmissionStatsImpl(
      totalEligibleUsers: (json['totalEligibleUsers'] as num).toInt(),
      totalSubmissions: (json['totalSubmissions'] as num).toInt(),
      totalInProgress: (json['totalInProgress'] as num).toInt(),
      completionRate: (json['completionRate'] as num).toDouble(),
      lastSubmissionAt: json['lastSubmissionAt'] == null
          ? null
          : DateTime.parse(json['lastSubmissionAt'] as String),
    );

Map<String, dynamic> _$$SubmissionStatsImplToJson(
        _$SubmissionStatsImpl instance) =>
    <String, dynamic>{
      'totalEligibleUsers': instance.totalEligibleUsers,
      'totalSubmissions': instance.totalSubmissions,
      'totalInProgress': instance.totalInProgress,
      'completionRate': instance.completionRate,
      'lastSubmissionAt': instance.lastSubmissionAt?.toIso8601String(),
    };
