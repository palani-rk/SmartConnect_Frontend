//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:questionnaire_responses_api/src/api_util.dart';
import 'package:questionnaire_responses_api/src/model/save_section_response_dto.dart';
import 'package:questionnaire_responses_api/src/model/save_section_response_result_dto.dart';
import 'package:questionnaire_responses_api/src/model/section_response_dto.dart';

class QuestionnaireResponsesSectionBasedApi {
  final Dio _dio;

  final Serializers _serializers;

  const QuestionnaireResponsesSectionBasedApi(this._dio, this._serializers);

  /// Get section responses for current user
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> sectionResponsesControllerGetSectionResponses({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses'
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

    return _response;
  }

  /// Get section status for current user
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SectionResponseDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SectionResponseDto>>
      sectionResponsesControllerGetSectionStatus({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/status'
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

    SectionResponseDto? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SectionResponseDto),
            ) as SectionResponseDto;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SectionResponseDto>(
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

  /// Save section responses (bulk operation)
  ///
  ///
  /// Parameters:
  /// * [channelId] - Channel UUID
  /// * [assignmentId] - Assignment UUID
  /// * [sectionKey] - Section business key
  /// * [saveSectionResponseDto]
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SaveSectionResponseResultDto] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SaveSectionResponseResultDto>>
      sectionResponsesControllerSaveSectionResponses({
    required String channelId,
    required String assignmentId,
    required String sectionKey,
    required SaveSectionResponseDto saveSectionResponseDto,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path =
        r'/api/channels/{channelId}/questionnaires/{assignmentId}/sections/{sectionKey}/responses'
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
      const _type = FullType(SaveSectionResponseDto);
      _bodyData =
          _serializers.serialize(saveSectionResponseDto, specifiedType: _type);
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

    SaveSectionResponseResultDto? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null
          ? null
          : _serializers.deserialize(
              rawResponse,
              specifiedType: const FullType(SaveSectionResponseResultDto),
            ) as SaveSectionResponseResultDto;
    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SaveSectionResponseResultDto>(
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
