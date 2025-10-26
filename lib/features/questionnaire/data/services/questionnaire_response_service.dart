import 'package:dio/dio.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:smartconnect_flutter/core/network/dio_client.dart';
import 'package:questionnaire_responses_api/questionnaire_responses_api.dart';
import 'package:smartconnect_flutter/features/questionnaire/data/exceptions/questionnaire_exceptions.dart';

/// Service for managing questionnaire responses
/// Uses OpenAPI-generated DTOs directly (no transformation layer)
class QuestionnaireResponseService {
  final QuestionnaireResponsesIndividualQuestionsApi _individualApi;
  final QuestionnaireResponsesSectionBasedApi _sectionApi;
  final QuestionnaireResponsesSubmissionsApi _submissionApi;
  final Serializers _serializers;

  QuestionnaireResponseService({required DioClient dioClient})
      : _individualApi = QuestionnaireResponsesIndividualQuestionsApi(
          dioClient.dio,
          standardSerializers,
        ),
        _sectionApi = QuestionnaireResponsesSectionBasedApi(
          dioClient.dio,
          standardSerializers,
        ),
        _submissionApi = QuestionnaireResponsesSubmissionsApi(
          dioClient.dio,
          standardSerializers,
        ),
        _serializers = standardSerializers;

  /// Load existing response data for all sections
  /// Returns OpenAPI DTOs directly - no transformation
  /// Silently skips sections with no saved data (404 responses)
  Future<Map<String, SectionResponseDto>> loadResponses({
    required String channelId,
    required String assignmentId,
    required List<String> sectionKeys,
  }) async {
    final Map<String, SectionResponseDto> responses = {};

    for (final sectionKey in sectionKeys) {
      try {
        final response = await _sectionApi.sectionResponsesControllerGetSectionStatus(
          channelId: channelId,
          assignmentId: assignmentId,
          sectionKey: sectionKey,
        );

        if (response.data != null) {
          // Return DTO directly - no mapping needed!
          responses[sectionKey] = response.data!;
        }
      } on DioException catch (e) {
        if (e.response?.statusCode == 404) {
          // Section not yet answered - expected, continue
          continue;
        } else if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
          throw QuestionnaireNotFoundException(
            message: 'Unauthorized access to questionnaire',
            assignmentId: assignmentId,
          );
        } else {
          throw ResponseSaveException(
            message: 'Failed to load section $sectionKey: ${e.message}',
            sectionKey: sectionKey,
          );
        }
      }
    }

    return responses;
  }

  /// Save all responses for a completed section
  /// Accepts OpenAPI DTOs directly - minimal transformation
  Future<void> saveSection({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required BuiltList<QuestionResponseDto> questionResponses,
  }) async {
    // Validation
    if (questionResponses.isEmpty) {
      throw ResponseValidationException(
        message: 'Cannot save empty section',
        questionKey: '',
        validationRule: 'non-empty',
      );
    }

    try {
      // Simple conversion: QuestionResponseDto → QuestionResponseInputDto
      // Just extract the fields we need for the request
      final inputDtos = questionResponses.map((dto) {
        return QuestionResponseInputDto((b) {
          b.questionKey = dto.questionKey;
          b.value = dto.responseValue;  // Direct passthrough
        });
      }).toList();

      final saveDto = SaveSectionResponseDto((b) {
        b.questionResponses = ListBuilder<QuestionResponseInputDto>(inputDtos);
      });

      // Call API
      final response = await _sectionApi.sectionResponsesControllerSaveSectionResponses(
        channelId: channelId,
        assignmentId: assignmentId,
        sectionKey: sectionKey,
        saveSectionResponseDto: saveDto,
      );

      // Validate response
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ResponseSaveException(
          message: 'Failed to save section',
          sectionKey: sectionKey,
          questionKeys: questionResponses.map((r) => r.questionKey).toList(),
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw ResponseValidationException(
          message: e.response?.data?['message']?.toString() ?? 'Invalid response data',
          questionKey: '',
          validationRule: 'server-validation',
        );
      } else if (e.response?.statusCode == 410) {
        throw QuestionnaireExpiredException(
          message: 'Questionnaire has expired',
          assignmentId: assignmentId,
        );
      }
      throw ResponseSaveException(
        message: 'Failed to save section: ${e.message}',
        sectionKey: sectionKey,
        questionKeys: questionResponses.map((r) => r.questionKey).toList(),
      );
    }
  }

  /// Update individual question response
  /// Used for editing previously completed sections
  ///
  /// Note: The OpenAPI spec for this endpoint does not show a request body parameter,
  /// which seems incorrect for a POST endpoint. This implementation follows the spec,
  /// but may need adjustment once backend clarifies the correct signature.
  Future<void> updateQuestionResponse({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required String questionKey,
    required dynamic value,
  }) async {
    try {
      // Note: Current OpenAPI spec shows no body parameter
      // This may need to be updated once backend clarifies
      final response = await _individualApi.questionResponsesControllerSaveQuestionResponse(
        channelId: channelId,
        assignmentId: assignmentId,
        sectionKey: sectionKey,
        questionKey: questionKey,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ResponseSaveException(
          message: 'Failed to update question',
          sectionKey: sectionKey,
          questionKeys: [questionKey],
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw QuestionnaireNotFoundException(
          message: 'Question not found',
          assignmentId: assignmentId,
        );
      }
      throw ResponseSaveException(
        message: 'Failed to update question: ${e.message}',
        sectionKey: sectionKey,
        questionKeys: [questionKey],
      );
    }
  }

  /// Final submission of completed questionnaire
  /// Validates all sections are complete server-side
  /// Returns submission confirmation
  Future<SubmissionResponseDto> submitQuestionnaire({
    required String channelId,
    required String assignmentId,
  }) async {
    try {
      final response = await _submissionApi.submissionsControllerSubmitQuestionnaire(
        channelId: channelId,
        assignmentId: assignmentId,
      );

      if (response.data == null) {
        throw ResponseSaveException(
          message: 'Submission failed - no response data',
          sectionKey: '',
        );
      }

      return response.data!;
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        // Parse incomplete submission error
        try {
          final errorDto = _serializers.deserialize(
            e.response?.data,
            specifiedType: const FullType(IncompleteSubmissionErrorDto),
          ) as IncompleteSubmissionErrorDto?;

          if (errorDto != null) {
            final missingQuestions = errorDto.missingRequired
                .map((dto) => MissingQuestion(
                      sectionKey: dto.sectionKey,
                      questionKey: dto.questionKey,
                      questionText: dto.questionText,
                    ))
                .toList();

            throw SubmissionIncompleteException(
              message: 'Cannot submit: ${missingQuestions.length} required questions unanswered',
              missingQuestions: missingQuestions,
            );
          }
        } catch (deserializationError) {
          // Fall through to generic error if deserialization fails
        }

        throw ResponseValidationException(
          message: e.response?.data?['message']?.toString() ?? 'Submission validation failed',
          questionKey: '',
          validationRule: 'submission',
        );
      } else if (e.response?.statusCode == 410) {
        throw QuestionnaireExpiredException(
          message: 'Questionnaire has expired',
          assignmentId: assignmentId,
        );
      } else if (e.response?.statusCode == 409) {
        throw QuestionnaireAlreadyCompletedException(
          message: 'Questionnaire already submitted',
          assignmentId: assignmentId,
        );
      }

      throw ResponseSaveException(
        message: 'Submission failed: ${e.message}',
        sectionKey: '',
      );
    }
  }
}
