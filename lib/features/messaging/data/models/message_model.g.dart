// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  id: json['id'] as String,
  channelId: json['channelId'] as String,
  userId: json['userId'] as String,
  content: json['content'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  user: MessageUserModel.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'userId': instance.userId,
      'content': instance.content,
      'createdAt': instance.createdAt.toIso8601String(),
      'user': instance.user,
    };

MessageUserModel _$MessageUserModelFromJson(Map<String, dynamic> json) =>
    MessageUserModel(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$MessageUserModelToJson(MessageUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
    };

MessageListResponseModel _$MessageListResponseModelFromJson(
  Map<String, dynamic> json,
) => MessageListResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
);

Map<String, dynamic> _$MessageListResponseModelToJson(
  MessageListResponseModel instance,
) => <String, dynamic>{
  'data': instance.data,
  'total': instance.total,
  'page': instance.page,
  'limit': instance.limit,
  'totalPages': instance.totalPages,
  'hasMore': instance.hasMore,
};

CreateMessageRequestModel _$CreateMessageRequestModelFromJson(
  Map<String, dynamic> json,
) => CreateMessageRequestModel(content: json['content'] as String);

Map<String, dynamic> _$CreateMessageRequestModelToJson(
  CreateMessageRequestModel instance,
) => <String, dynamic>{'content': instance.content};
