import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../exceptions/questionnaire_exceptions.dart';

/// API client for questionnaire-related operations
/// Reuses existing DioClient infrastructure with JWT auth and error handling
class QuestionnaireApiClient {
  final DioClient _dioClient;

  QuestionnaireApiClient({required DioClient dioClient})
      : _dioClient = dioClient;

  /// Fetch all questionnaire assignments for a channel
  /// GET /api/channels/:channelId/questionnaire-assignments
  Future<List<Map<String, dynamic>>> getChannelAssignments(
      String channelId) async {
    try {
      final response = await _dioClient.get<Map<String, dynamic>>(
        ApiConstants.channelQuestionnaireAssignments(channelId),
      );

      if (response.data == null) {
        return [];
      }

      // Backend returns: { assignments: [...], pagination: {...} }
      final data = response.data!;
      final assignments = data['assignments'] as List<dynamic>?;

      if (assignments == null || assignments.isEmpty) {
        return [];
      }

      return List<Map<String, dynamic>>.from(
        assignments.map((item) => item as Map<String, dynamic>),
      );
    } on ServerException catch (e) {
      // For list endpoints, 404 means empty list, not an error
      if (e.statusCode == 404) {
        return [];
      }
      rethrow;
    }
  }

  /// Fetch a specific questionnaire assignment
  /// GET /api/channels/:channelId/questionnaire-assignments/:assignmentId
  Future<Map<String, dynamic>> getAssignment(
    String channelId,
    String assignmentId,
  ) async {
    try {
      final response = await _dioClient.get<Map<String, dynamic>>(
        ApiConstants.questionnaireAssignment(channelId, assignmentId),
      );

      if (response.data == null) {
        throw QuestionnaireNotFoundException(
          message: 'Assignment not found',
          assignmentId: assignmentId,
        );
      }

      return response.data!;
    } on ServerException catch (e) {
      if (e.statusCode == 404) {
        throw QuestionnaireNotFoundException(
          message: 'Assignment not found',
          assignmentId: assignmentId,
        );
      } else if (e.statusCode == 410) {
        throw QuestionnaireExpiredException(
          message: 'Questionnaire has expired',
          assignmentId: assignmentId,
        );
      }
      rethrow;
    }
  }

  /// Update questionnaire assignment status
  /// PUT /api/channels/:channelId/questionnaire-assignments/:assignmentId
  Future<Map<String, dynamic>> updateAssignmentStatus(
    String channelId,
    String assignmentId, {
    required String status,
  }) async {
    try {
      final response = await _dioClient.put<Map<String, dynamic>>(
        ApiConstants.questionnaireAssignment(channelId, assignmentId),
        data: {'status': status},
      );

      if (response.data == null) {
        throw ServerException(
          message: 'Failed to update assignment status',
          statusCode: response.statusCode,
        );
      }

      return response.data!;
    } on ServerException catch (e) {
      if (e.statusCode == 404) {
        throw QuestionnaireNotFoundException(
          message: 'Assignment not found',
          assignmentId: assignmentId,
        );
      }
      rethrow;
    }
  }

  /// Delete questionnaire assignment
  /// DELETE /api/channels/:channelId/questionnaire-assignments/:assignmentId
  Future<void> deleteAssignment(
    String channelId,
    String assignmentId,
  ) async {
    try {
      await _dioClient.delete(
        ApiConstants.questionnaireAssignment(channelId, assignmentId),
      );
    } on ServerException catch (e) {
      if (e.statusCode == 404) {
        throw QuestionnaireNotFoundException(
          message: 'Assignment not found',
          assignmentId: assignmentId,
        );
      }
      rethrow;
    }
  }

  /// Fetch organization branding/theme settings
  /// GET /api/branding
  Future<Map<String, dynamic>> getBranding() async {
    try {
      final response = await _dioClient.get<Map<String, dynamic>>(
        ApiConstants.branding,
      );

      if (response.data == null) {
        throw BrandingNotFoundException(
          message: 'Branding settings not found',
        );
      }

      return response.data!;
    } on ServerException catch (e) {
      if (e.statusCode == 404) {
        throw BrandingNotFoundException(
          message: 'Branding settings not found',
        );
      }
      rethrow;
    }
  }
}
