import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

class RefreshTokenUseCase {
  final AuthRepository repository;

  const RefreshTokenUseCase({required this.repository});

  Future<Either<Failure, Map<String, dynamic>>> call({
    required String refreshToken,
  }) async {
    return await repository.refreshTokens(refreshToken: refreshToken);
  }
}