import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/channel_model.dart';

abstract class ChannelRemoteDataSource {
  Future<ChannelListModel> getChannels({
    int page = 1,
    int limit = 10,
  });

  Future<ChannelModel> getChannelById(String channelId);

  Future<List<ChannelMemberModel>> getChannelMembers(String channelId);
}

class ChannelRemoteDataSourceImpl implements ChannelRemoteDataSource {
  const ChannelRemoteDataSourceImpl({required this.dioClient});

  final DioClient dioClient;

  @override
  Future<ChannelListModel> getChannels({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await dioClient.get(
        ApiConstants.channels,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );

      if (response.statusCode == 200) {
        return ChannelListModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: 'Failed to load channels',
          statusCode: response.statusCode ?? 500,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(
        message: 'Network error occurred while loading channels',
        statusCode: 500,
      );
    }
  }

  @override
  Future<ChannelModel> getChannelById(String channelId) async {
    try {
      final response = await dioClient.get('${ApiConstants.channels}/$channelId');

      if (response.statusCode == 200) {
        return ChannelModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          message: 'Failed to load channel details',
          statusCode: response.statusCode ?? 500,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(
        message: 'Network error occurred while loading channel',
        statusCode: 500,
      );
    }
  }

  @override
  Future<List<ChannelMemberModel>> getChannelMembers(String channelId) async {
    try {
      final response = await dioClient.get('${ApiConstants.channels}/$channelId/users');

      if (response.statusCode == 200) {
        final List<dynamic> membersList = response.data as List<dynamic>;
        return membersList
            .map((member) => ChannelMemberModel.fromJson(member as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Failed to load channel members',
          statusCode: response.statusCode ?? 500,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(
        message: 'Network error occurred while loading channel members',
        statusCode: 500,
      );
    }
  }
}