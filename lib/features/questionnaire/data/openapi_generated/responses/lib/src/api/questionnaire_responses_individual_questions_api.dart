//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:questionnaire_responses_api/src/api_util.dart';
import 'package:questionnaire_responses_api/src/model/question_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_multiple_responses_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_responses_result_dto.dart';

class QuestionnaireResponsesIndividualQuestionsApi {
  final Dio _dio;

  final Serializers _serializers;

  const QuestionnaireResponsesIndividualQuestionsApi(
      this._dio, this._serializers);

  /// Delete individual question response
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [questionKey] - Question business key
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> questionResponsesControllerDeleteQuestionResponse({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required String questionKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey}'
            .replaceAll(
                '{' r'channelId' '}',
                encodeQueryParameter(
                        _serializers, channelId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'assignmentId' '}',
                encodeQueryParameter(
                        _serializers, assignmentId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'sectionKey' '}',
                encodeQueryParameter(
                        _serializers, sectionKey, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'questionKey' '}',
                encodeQueryParameter(
                        _serializers, questionKey, const FullType(String))
                    .toString());
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// Get individual question response
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [questionKey] - Question business key
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [QuestionResponseDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<QuestionResponseDto>>
      questionResponsesControllerGetQuestionResponse({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required String questionKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey}'
            .replaceAll(
                '{' r'channelId' '}',
                encodeQueryParameter(
                        _serializers, channelId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'assignmentId' '}',
                encodeQueryParameter(
                        _serializers, assignmentId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'sectionKey' '}',
                encodeQueryParameter(
                        _serializers, sectionKey, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'questionKey' '}',
                encodeQueryParameter(
                        _serializers, questionKey, const FullType(String))
                    .toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    QuestionResponseDto? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(QuestionResponseDto),
            ) as QuestionResponseDto;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<QuestionResponseDto>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Save multiple question responses (legacy/auto-save support)
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [saveMultipleResponsesDto]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SaveResponsesResultDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SaveResponsesResultDto>>
      questionResponsesControllerSaveMultipleResponses({
    required String channelId,
    required String assignmentId,
    required SaveMultipleResponsesDto saveMultipleResponsesDto,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/responses'
            .replaceAll(
                '{' r'channelId' '}',
                encodeQueryParameter(
                        _serializers, channelId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'assignmentId' '}',
                encodeQueryParameter(
                        _serializers, assignmentId, const FullType(String))
                    .toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearer',
          },
        ],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      const _type = FullType(SaveMultipleResponsesDto);
      _bodyData = _serializers.serialize(saveMultipleResponsesDto,
          specifiedType: _type);
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SaveResponsesResultDto? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SaveResponsesResultDto),
            ) as SaveResponsesResultDto;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SaveResponsesResultDto>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Save or update individual question response
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [questionKey] - Question business key
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [QuestionResponseDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<QuestionResponseDto>>
      questionResponsesControllerSaveQuestionResponse({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required String questionKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/questions/{sectionKey}/{questionKey}'
            .replaceAll(
                '{' r'channelId' '}',
                encodeQueryParameter(
                        _serializers, channelId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'assignmentId' '}',
                encodeQueryParameter(
                        _serializers, assignmentId, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'sectionKey' '}',
                encodeQueryParameter(
                        _serializers, sectionKey, const FullType(String))
                    .toString())
            .replaceAll(
                '{' r'questionKey' '}',
                encodeQueryParameter(
                        _serializers, questionKey, const FullType(String))
                    .toString());
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearer',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    QuestionResponseDto? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(QuestionResponseDto),
            ) as QuestionResponseDto;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<QuestionResponseDto>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }
}
