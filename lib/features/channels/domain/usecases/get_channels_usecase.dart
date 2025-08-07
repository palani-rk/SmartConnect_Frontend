import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/channel_entity.dart';
import '../repositories/channel_repository.dart';

class GetChannelsUseCase {
  const GetChannelsUseCase({required this.repository});

  final ChannelRepository repository;

  Future<Either<Failure, ChannelListEntity>> call({
    int page = 1,
    int limit = 10,
  }) async {
    return repository.getChannels(page: page, limit: limit);
  }
}