import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/channel_entity.dart';
import '../../domain/repositories/channel_repository.dart';
import '../datasources/channel_remote_datasource.dart';

class ChannelRepositoryImpl implements ChannelRepository {
  const ChannelRepositoryImpl({
    required this.remoteDataSource,
  });

  final ChannelRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, ChannelListEntity>> getChannels({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final channelList = await remoteDataSource.getChannels(
        page: page,
        limit: limit,
      );
      return Right(channelList.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred',
        statusCode: 500,
      ));
    }
  }

  @override
  Future<Either<Failure, ChannelEntity>> getChannelById(String channelId) async {
    try {
      final channel = await remoteDataSource.getChannelById(channelId);
      return Right(channel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred',
        statusCode: 500,
      ));
    }
  }

  @override
  Future<Either<Failure, List<ChannelMemberEntity>>> getChannelMembers(
    String channelId,
  ) async {
    try {
      final members = await remoteDataSource.getChannelMembers(channelId);
      return Right(members.map((member) => member.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } catch (e) {
      return Left(ServerFailure(
        message: 'An unexpected error occurred',
        statusCode: 500,
      ));
    }
  }
}