import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/message_model.dart';

class MessagingService {
  final DioClient _dioClient;

  MessagingService(this._dioClient);

  Future<MessageListResponseModel> getChannelMessages({
    required String channelId,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _dioClient.get(
      '${ApiConstants.channels}/$channelId/messages',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return MessageListResponseModel.fromJson(response.data);
  }

  Future<MessageModel> sendMessage({
    required String channelId,
    required String content,
  }) async {
    final request = CreateMessageRequestModel(content: content);
    
    final response = await _dioClient.post(
      '${ApiConstants.channels}/$channelId/messages',
      data: request.toJson(),
    );

    return MessageModel.fromJson(response.data);
  }
}