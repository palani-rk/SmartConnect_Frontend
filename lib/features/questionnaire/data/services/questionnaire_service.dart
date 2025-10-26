import '../../../../core/network/dio_client.dart';
import '../models/assignment/assignment.dart';
import '../models/template/question.dart';
import '../models/template/template.dart';
import '../exceptions/questionnaire_exceptions.dart';
import 'questionnaire_api_client.dart';

/// Service layer for questionnaire feature
/// Handles business logic, validation, and model transformation
class QuestionnaireService {
  final QuestionnaireApiClient _apiClient;

  // Simple in-memory cache for assignments
  final Map<String, TemplateAssignment> _assignmentCache = {};
  final Map<String, List<TemplateAssignment>> _channelAssignmentsCache = {};
  final Map<String, DateTime> _cacheTimestamps = {};

  // Cache duration: 5 minutes
  static const Duration _cacheDuration = Duration(minutes: 5);

  QuestionnaireService({required DioClient dioClient})
      : _apiClient = QuestionnaireApiClient(dioClient: dioClient);

  /// Load questionnaire assignment with full template structure
  /// Transforms API JSON response to TemplateAssignment domain model
  /// Uses in-memory caching with 5-minute expiration
  Future<TemplateAssignment> getAssignment({
    required String channelId,
    required String assignmentId,
    bool forceRefresh = false,
  }) async {
    final cacheKey = '$channelId:$assignmentId';

    // Check cache if not forcing refresh
    if (!forceRefresh && _assignmentCache.containsKey(cacheKey)) {
      final cachedTime = _cacheTimestamps[cacheKey];
      if (cachedTime != null &&
          DateTime.now().difference(cachedTime) < _cacheDuration) {
        return _assignmentCache[cacheKey]!;
      }
    }

    // Fetch from API
    final json = await _apiClient.getAssignment(channelId, assignmentId);
    final assignment = TemplateAssignment.fromJson(json);

    // Validate assignment structure
    if (!validateAssignment(assignment)) {
      throw QuestionnaireNotFoundException(
        message: 'Invalid questionnaire structure',
        assignmentId: assignmentId,
      );
    }

    // Cache the result
    _assignmentCache[cacheKey] = assignment;
    _cacheTimestamps[cacheKey] = DateTime.now();

    return assignment;
  }

  /// Load all assignments for a channel
  /// Transforms API JSON array to list of TemplateAssignment models
  /// Uses in-memory caching with 5-minute expiration
  /// Note: List endpoint returns simplified templates without sections
  Future<List<TemplateAssignment>> getChannelAssignments({
    required String channelId,
    bool forceRefresh = false,
  }) async {
    final cacheKey = 'channel:$channelId';

    // Check cache if not forcing refresh
    if (!forceRefresh && _channelAssignmentsCache.containsKey(cacheKey)) {
      final cachedTime = _cacheTimestamps[cacheKey];
      if (cachedTime != null &&
          DateTime.now().difference(cachedTime) < _cacheDuration) {
        return _channelAssignmentsCache[cacheKey]!;
      }
    }

    // Fetch from API
    final jsonList = await _apiClient.getChannelAssignments(channelId);

    final assignments = jsonList
        .map((json) => TemplateAssignment.fromJson(json))
        .toList();

    // Cache the result
    _channelAssignmentsCache[cacheKey] = assignments;
    _cacheTimestamps[cacheKey] = DateTime.now();

    return assignments;
  }

  /// Update assignment status
  /// Returns updated assignment model
  /// Invalidates cache for this assignment
  Future<TemplateAssignment> updateAssignmentStatus({
    required String channelId,
    required String assignmentId,
    required String status,
  }) async {
    final json = await _apiClient.updateAssignmentStatus(
      channelId,
      assignmentId,
      status: status,
    );

    final assignment = TemplateAssignment.fromJson(json);

    // Invalidate cache for this assignment and channel list
    _invalidateAssignmentCache(channelId, assignmentId);

    return assignment;
  }

  /// Delete assignment
  /// Invalidates cache for this assignment
  Future<void> deleteAssignment({
    required String channelId,
    required String assignmentId,
  }) async {
    await _apiClient.deleteAssignment(channelId, assignmentId);

    // Invalidate cache for this assignment and channel list
    _invalidateAssignmentCache(channelId, assignmentId);
  }

  /// Load organization branding configuration
  /// Returns branding map (to be transformed to BrandingConfig model later)
  Future<Map<String, dynamic>> getBranding() async {
    return await _apiClient.getBranding();
  }

  /// Validate assignment structure
  /// Ensures all required fields and nested data are present
  bool validateAssignment(TemplateAssignment assignment) {
    // Must have template
    if (assignment.template == null) return false;

    final template = assignment.template!;

    // Must have sections
    if (template.sections == null || template.sections!.isEmpty) {
      return false;
    }

    // Each section must have questions
    for (final section in template.sections!) {
      if (section.questions == null || section.questions!.isEmpty) {
        return false;
      }

      // Check for duplicate question keys
      final questionKeys = section.questions!.map((q) => q.questionKey).toSet();
      if (questionKeys.length != section.questions!.length) {
        return false;
      }

      // Validate questions with options have valid options
      for (final question in section.questions!) {
        if (!question.hasValidOptions) {
          return false;
        }
      }
    }

    // Check for duplicate section keys
    final sectionKeys = template.sections!.map((s) => s.sectionKey).toSet();
    if (sectionKeys.length != template.sections!.length) {
      return false;
    }

    return true;
  }

  /// Validate template structure independently
  bool validateTemplate(Template template) {
    // Must have sections
    if (template.sections == null || template.sections!.isEmpty) {
      return false;
    }

    // Each section must have questions
    for (final section in template.sections!) {
      if (section.questions == null || section.questions!.isEmpty) {
        return false;
      }

      // Check for duplicate question keys
      final questionKeys = section.questions!.map((q) => q.questionKey).toSet();
      if (questionKeys.length != section.questions!.length) {
        return false;
      }
    }

    // Check for duplicate section keys
    final sectionKeys = template.sections!.map((s) => s.sectionKey).toSet();
    if (sectionKeys.length != template.sections!.length) {
      return false;
    }

    return true;
  }

  /// Get active assignments for a channel
  /// Filters assignments by active status
  Future<List<TemplateAssignment>> getActiveAssignments({
    required String channelId,
  }) async {
    final assignments = await getChannelAssignments(channelId: channelId);
    return assignments.where((a) => a.isActive).toList();
  }

  /// Get overdue assignments for a channel
  /// Filters assignments that are past due date and still active
  Future<List<TemplateAssignment>> getOverdueAssignments({
    required String channelId,
  }) async {
    final assignments = await getChannelAssignments(channelId: channelId);
    return assignments.where((a) => a.isOverdue).toList();
  }

  /// Check if a section should be visible to the user
  /// Considers assignment settings for hidden sections
  bool isSectionVisible({
    required TemplateAssignment assignment,
    required String sectionKey,
  }) {
    return !assignment.isSectionHidden(sectionKey);
  }

  /// Get visible sections for an assignment
  /// Filters out hidden sections based on assignment settings
  List<dynamic> getVisibleSections(TemplateAssignment assignment) {
    return assignment.visibleSections;
  }

  /// Get completion statistics for an assignment
  /// Returns completion percentage and submission stats
  Map<String, dynamic> getCompletionStats(TemplateAssignment assignment) {
    return {
      'completionPercentage': assignment.completionPercentage,
      'totalEligibleUsers': assignment.submissionStats?.totalEligibleUsers ?? 0,
      'totalSubmissions': assignment.submissionStats?.totalSubmissions ?? 0,
      'totalInProgress': assignment.submissionStats?.totalInProgress ?? 0,
      'completionRate': assignment.submissionStats?.completionRate ?? 0.0,
      'lastSubmissionAt': assignment.submissionStats?.lastSubmissionAt,
    };
  }

  // Cache management methods

  /// Invalidate cache for a specific assignment
  void _invalidateAssignmentCache(String channelId, String assignmentId) {
    final assignmentKey = '$channelId:$assignmentId';
    final channelKey = 'channel:$channelId';

    _assignmentCache.remove(assignmentKey);
    _channelAssignmentsCache.remove(channelKey);
    _cacheTimestamps.remove(assignmentKey);
    _cacheTimestamps.remove(channelKey);
  }

  /// Clear all cached data
  void clearCache() {
    _assignmentCache.clear();
    _channelAssignmentsCache.clear();
    _cacheTimestamps.clear();
  }

  /// Clear cache for a specific channel
  void clearChannelCache(String channelId) {
    final channelKey = 'channel:$channelId';
    _channelAssignmentsCache.remove(channelKey);
    _cacheTimestamps.remove(channelKey);

    // Remove all assignment caches for this channel
    final keysToRemove = _assignmentCache.keys
        .where((key) => key.startsWith('$channelId:'))
        .toList();

    for (final key in keysToRemove) {
      _assignmentCache.remove(key);
      _cacheTimestamps.remove(key);
    }
  }
}
