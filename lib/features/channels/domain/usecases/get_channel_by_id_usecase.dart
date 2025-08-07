import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/channel_entity.dart';
import '../repositories/channel_repository.dart';

class GetChannelByIdUseCase {
  const GetChannelByIdUseCase({required this.repository});

  final ChannelRepository repository;

  Future<Either<Failure, ChannelEntity>> call(String channelId) async {
    return repository.getChannelById(channelId);
  }
}