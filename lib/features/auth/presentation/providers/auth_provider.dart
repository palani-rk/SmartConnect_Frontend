import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/auth_state_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/refresh_token_usecase.dart';

part 'auth_provider.g.dart';

// Core providers
@riverpod
SecureStorageService secureStorageService(SecureStorageServiceRef ref) {
  return SecureStorageService();
}

@riverpod
DioClient dioClient(DioClientRef ref) {
  return DioClient(storageService: ref.read(secureStorageServiceProvider));
}

// Data source providers
@riverpod
AuthLocalDataSource authLocalDataSource(AuthLocalDataSourceRef ref) {
  return AuthLocalDataSourceImpl(
    storageService: ref.read(secureStorageServiceProvider),
  );
}

@riverpod
AuthRemoteDataSource authRemoteDataSource(AuthRemoteDataSourceRef ref) {
  return AuthRemoteDataSourceImpl(
    dioClient: ref.read(dioClientProvider),
  );
}

// Repository provider
@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepositoryImpl(
    localDataSource: ref.read(authLocalDataSourceProvider),
    remoteDataSource: ref.read(authRemoteDataSourceProvider),
  );
}

// Use case providers
@riverpod
LoginUseCase loginUseCase(LoginUseCaseRef ref) {
  return LoginUseCase(repository: ref.read(authRepositoryProvider));
}

@riverpod
LogoutUseCase logoutUseCase(LogoutUseCaseRef ref) {
  return LogoutUseCase(repository: ref.read(authRepositoryProvider));
}

@riverpod
GetCurrentUserUseCase getCurrentUserUseCase(GetCurrentUserUseCaseRef ref) {
  return GetCurrentUserUseCase(repository: ref.read(authRepositoryProvider));
}

@riverpod
RefreshTokenUseCase refreshTokenUseCase(RefreshTokenUseCaseRef ref) {
  return RefreshTokenUseCase(repository: ref.read(authRepositoryProvider));
}

// Auth state notifier
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<AuthStateEntity> build() async {
    // Check if user is already authenticated
    final repository = ref.read(authRepositoryProvider);
    final isLoggedInResult = await repository.isLoggedIn();

    return isLoggedInResult.fold(
      (failure) => const UnauthenticatedState(),
      (isLoggedIn) async {
        if (isLoggedIn) {
          final userResult = await repository.getCurrentUser();
          return userResult.fold(
            (failure) => const UnauthenticatedState(),
            (user) => AuthenticatedState(
              user: user,
              accessToken: '',
              refreshToken: '',
            ),
          );
        }
        return const UnauthenticatedState();
      },
    );
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    final loginUseCase = ref.read(loginUseCaseProvider);
    final result = await loginUseCase.call(
      email: email,
      password: password,
    );

    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) => AsyncData(
        AuthenticatedState(
          user: data['user'] as UserEntity,
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
        ),
      ),
    );
  }

  Future<void> logout() async {
    final logoutUseCase = ref.read(logoutUseCaseProvider);
    await logoutUseCase.call();
    
    state = const AsyncData(UnauthenticatedState());
  }

  Future<void> refreshAuthState() async {
    final repository = ref.read(authRepositoryProvider);
    final userResult = await repository.getCurrentUser();

    state = userResult.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(
        AuthenticatedState(
          user: user,
          accessToken: '',
          refreshToken: '',
        ),
      ),
    );
  }

  void clearError() {
    if (state.hasError) {
      state = const AsyncData(UnauthenticatedState());
    }
  }
}

// Convenience providers for UI
@riverpod
bool isAuthenticated(IsAuthenticatedRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.maybeWhen(
    data: (state) => state is AuthenticatedState,
    orElse: () => false,
  );
}

@riverpod
UserEntity? currentUser(CurrentUserRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.maybeWhen(
    data: (state) => state is AuthenticatedState ? state.user : null,
    orElse: () => null,
  );
}

@riverpod
bool isLoading(IsLoadingRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.isLoading;
}

@riverpod
String? authError(AuthErrorRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.maybeWhen(
    error: (error, stackTrace) => error.toString(),
    orElse: () => null,
  );
}