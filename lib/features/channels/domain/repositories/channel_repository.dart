import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/channel_entity.dart';

abstract class ChannelRepository {
  Future<Either<Failure, ChannelListEntity>> getChannels({
    int page = 1,
    int limit = 10,
  });

  Future<Either<Failure, ChannelEntity>> getChannelById(String channelId);

  Future<Either<Failure, List<ChannelMemberEntity>>> getChannelMembers(
    String channelId,
  );
}