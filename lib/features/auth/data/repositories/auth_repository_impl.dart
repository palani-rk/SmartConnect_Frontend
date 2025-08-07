import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.login(
        email: email,
        password: password,
      );

      // Save tokens locally
      await localDataSource.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );

      // Save user profile locally
      await localDataSource.saveUser(response.user);

      return Right({
        'accessToken': response.accessToken,
        'refreshToken': response.refreshToken,
        'user': response.user.toEntity(),
      });
    } on AuthException catch (e) {
      return Left(AuthFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(
        message: e.message,
        errors: e.errors,
      ));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred during login',
      ));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> refreshTokens({
    required String refreshToken,
  }) async {
    try {
      // Check if refresh token is expired
      if (JwtDecoder.isExpired(refreshToken)) {
        await localDataSource.clearAuthData();
        return Left(TokenExpiredFailure());
      }

      final response = await remoteDataSource.refreshTokens(
        refreshToken: refreshToken,
      );

      // Save new tokens locally
      await localDataSource.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );

      return Right({
        'accessToken': response.accessToken,
        'refreshToken': response.refreshToken,
      });
    } on AuthException catch (e) {
      await localDataSource.clearAuthData();
      return Left(AuthFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on ServerException catch (e) {
      if (e.statusCode == 401) {
        await localDataSource.clearAuthData();
      }
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred during token refresh',
      ));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      // Try to logout from server first
      try {
        await remoteDataSource.logout();
      } catch (e) {
        // Even if server logout fails, we should clear local data
        debugPrint('Server logout failed: $e');
      }

      // Always clear local auth data
      await localDataSource.clearAuthData();

      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred during logout',
      ));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      // Try to get cached user first
      final cachedUser = await localDataSource.getCachedUser();
      if (cachedUser != null) {
        // Check if we need to refresh from server
        final accessToken = await localDataSource.getAccessToken();
        if (accessToken != null && !JwtDecoder.isExpired(accessToken)) {
          return Right(cachedUser.toEntity());
        }
      }

      // If no cached user or token expired, fetch from server
      final user = await remoteDataSource.getCurrentUser();
      
      // Update cached user
      await localDataSource.saveUser(user);

      return Right(user.toEntity());
    } on AuthException catch (e) {
      await localDataSource.clearAuthData();
      return Left(AuthFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on NetworkException catch (e) {
      // If network error and we have cached user, return cached
      final cachedUser = await localDataSource.getCachedUser();
      if (cachedUser != null) {
        return Right(cachedUser.toEntity());
      }
      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred while fetching user profile',
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final hasTokens = await localDataSource.hasValidTokens();
      if (!hasTokens) return const Right(false);

      final accessToken = await localDataSource.getAccessToken();
      if (accessToken == null) return const Right(false);

      // Check if access token is expired
      final isExpired = JwtDecoder.isExpired(accessToken);
      if (isExpired) {
        // Try to refresh token
        final refreshToken = await localDataSource.getRefreshToken();
        if (refreshToken != null) {
          final result = await refreshTokens(refreshToken: refreshToken);
          return result.fold(
            (failure) => const Right(false),
            (success) => const Right(true),
          );
        }
        return const Right(false);
      }

      return const Right(true);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  Future<Either<Failure, void>> clearAuthData() async {
    try {
      await localDataSource.clearAuthData();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(
        message: 'Failed to clear authentication data',
      ));
    }
  }
}