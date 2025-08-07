import 'package:flutter/foundation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';
import '../models/refresh_token_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  });

  Future<RefreshTokenResponseModel> refreshTokens({
    required String refreshToken,
  });

  Future<void> logout();

  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  const AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final requestModel = LoginRequestModel(
        email: email,
        password: password,
      );

      debugPrint('🔑 Attempting login for: $email');
      
      final response = await dioClient.post(
        ApiConstants.login,
        data: requestModel.toJson(),
      );

      debugPrint('📡 Login response status: ${response.statusCode}');
      debugPrint('📡 Login response data: ${response.data}');

      if (response.statusCode == 200) {
        try {
          return LoginResponseModel.fromJson(response.data);
        } catch (parseError) {
          debugPrint('❌ Error parsing login response: $parseError');
          debugPrint('📊 Raw response data: ${response.data}');
          throw ServerException(
            message: 'Failed to parse login response: $parseError',
            statusCode: 500,
          );
        }
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      debugPrint('🚨 Login error: $e');
      if (e is ServerException || e is NetworkException || e is AuthException) {
        rethrow;
      }
      throw ServerException(
        message: 'An unexpected error occurred during login: ${e.toString()}',
        statusCode: 500,
      );
    }
  }

  @override
  Future<RefreshTokenResponseModel> refreshTokens({
    required String refreshToken,
  }) async {
    try {
      final requestModel = RefreshTokenModel(refreshToken: refreshToken);

      final response = await dioClient.post(
        ApiConstants.refresh,
        data: requestModel.toJson(),
      );

      if (response.statusCode == 200) {
        return RefreshTokenResponseModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Token refresh failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException || e is AuthException) {
        rethrow;
      }
      throw ServerException(
        message: 'An unexpected error occurred during token refresh',
        statusCode: 500,
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      final response = await dioClient.post(ApiConstants.logout);

      if (response.statusCode != 204) {
        throw ServerException(
          message: response.data?['message'] ?? 'Logout failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException || e is AuthException) {
        rethrow;
      }
      throw ServerException(
        message: 'An unexpected error occurred during logout',
        statusCode: 500,
      );
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dioClient.get(ApiConstants.me);

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data?['message'] ?? 'Failed to get user profile',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException || e is AuthException) {
        rethrow;
      }
      throw ServerException(
        message: 'An unexpected error occurred while fetching user profile',
        statusCode: 500,
      );
    }
  }
}