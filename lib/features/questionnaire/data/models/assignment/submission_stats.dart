import 'package:freezed_annotation/freezed_annotation.dart';

part 'submission_stats.freezed.dart';
part 'submission_stats.g.dart';

/// Submission statistics - matches backend SubmissionStatsDto
@freezed
class SubmissionStats with _$SubmissionStats {
  const factory SubmissionStats({
    required int totalEligibleUsers,
    required int totalSubmissions,
    required int totalInProgress,
    required double completionRate,
    DateTime? lastSubmissionAt,
  }) = _SubmissionStats;

  factory SubmissionStats.fromJson(Map<String, dynamic> json) =>
      _$SubmissionStatsFromJson(json);
}
