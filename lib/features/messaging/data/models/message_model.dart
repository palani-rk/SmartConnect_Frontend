import 'package:json_annotation/json_annotation.dart';

part 'message_model.g.dart';

@JsonSerializable()
class MessageModel {
  final String id;
  final String channelId;
  final String userId;
  final String content;
  final DateTime createdAt;
  final MessageUserModel user;

  const MessageModel({
    required this.id,
    required this.channelId,
    required this.userId,
    required this.content,
    required this.createdAt,
    required this.user,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}

@JsonSerializable()
class MessageUserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;

  const MessageUserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  String get fullName => '$firstName $lastName';

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0] : '';
    final last = lastName.isNotEmpty ? lastName[0] : '';
    return '$first$last'.toUpperCase();
  }

  factory MessageUserModel.fromJson(Map<String, dynamic> json) => _$MessageUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageUserModelToJson(this);
}

@JsonSerializable()
class MessageListResponseModel {
  final List<MessageModel> data;
  final int total;
  final int page;
  final int limit;
  final int totalPages;
  final bool hasMore;

  const MessageListResponseModel({
    required this.data,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
    required this.hasMore,
  });

  factory MessageListResponseModel.fromJson(Map<String, dynamic> json) => _$MessageListResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MessageListResponseModelToJson(this);
}

@JsonSerializable()
class CreateMessageRequestModel {
  final String content;

  const CreateMessageRequestModel({
    required this.content,
  });

  factory CreateMessageRequestModel.fromJson(Map<String, dynamic> json) => _$CreateMessageRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateMessageRequestModelToJson(this);
}