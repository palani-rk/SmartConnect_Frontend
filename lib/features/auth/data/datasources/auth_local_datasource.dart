import 'dart:convert';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<void> saveAccessToken(String accessToken);

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> saveUser(UserModel user);

  Future<UserModel?> getCachedUser();

  Future<void> clearAuthData();

  Future<bool> hasValidTokens();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorageService storageService;

  const AuthLocalDataSourceImpl({required this.storageService});

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await storageService.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
    } catch (e) {
      throw CacheException(message: 'Failed to save authentication tokens');
    }
  }

  @override
  Future<void> saveAccessToken(String accessToken) async {
    try {
      await storageService.saveAccessToken(accessToken);
    } catch (e) {
      throw CacheException(message: 'Failed to save access token');
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      return await storageService.getAccessToken();
    } catch (e) {
      throw CacheException(message: 'Failed to retrieve access token');
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await storageService.getRefreshToken();
    } catch (e) {
      throw CacheException(message: 'Failed to retrieve refresh token');
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await storageService.saveUserProfile(userJson);
    } catch (e) {
      throw CacheException(message: 'Failed to save user profile');
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final userJson = await storageService.getUserProfile();
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return UserModel.fromJson(userMap);
      }
      return null;
    } catch (e) {
      throw CacheException(message: 'Failed to retrieve cached user profile');
    }
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await storageService.clearAuthData();
    } catch (e) {
      throw CacheException(message: 'Failed to clear authentication data');
    }
  }

  @override
  Future<bool> hasValidTokens() async {
    try {
      return await storageService.hasValidTokens();
    } catch (e) {
      return false;
    }
  }
}