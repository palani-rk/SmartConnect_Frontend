// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChannelModel _$ChannelModelFromJson(Map<String, dynamic> json) => ChannelModel(
  id: json['id'] as String,
  name: json['name'] as String,
  organizationId: json['organizationId'] as String,
  createdBy: json['createdBy'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  description: json['description'] as String?,
  status:
      $enumDecodeNullable(_$ChannelStatusEnumMap, json['status']) ??
      ChannelStatus.active,
  lastMessage: json['lastMessage'] as String?,
  lastMessageAt: json['lastMessageAt'] == null
      ? null
      : DateTime.parse(json['lastMessageAt'] as String),
  unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
  memberCount: (json['memberCount'] as num?)?.toInt() ?? 0,
  members:
      (json['members'] as List<dynamic>?)
          ?.map((e) => ChannelMemberModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ChannelModelToJson(ChannelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'status': _$ChannelStatusEnumMap[instance.status]!,
      'organizationId': instance.organizationId,
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lastMessage': instance.lastMessage,
      'lastMessageAt': instance.lastMessageAt?.toIso8601String(),
      'unreadCount': instance.unreadCount,
      'memberCount': instance.memberCount,
      'members': instance.members,
    };

const _$ChannelStatusEnumMap = {
  ChannelStatus.active: 'active',
  ChannelStatus.archived: 'archived',
};

ChannelMemberModel _$ChannelMemberModelFromJson(Map<String, dynamic> json) =>
    ChannelMemberModel(
      id: json['id'] as String,
      user: ChannelUserModel.fromJson(json['user'] as Map<String, dynamic>),
      role: $enumDecode(_$ChannelMemberRoleEnumMap, json['role']),
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );

Map<String, dynamic> _$ChannelMemberModelToJson(ChannelMemberModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'role': _$ChannelMemberRoleEnumMap[instance.role]!,
      'joinedAt': instance.joinedAt.toIso8601String(),
    };

const _$ChannelMemberRoleEnumMap = {
  ChannelMemberRole.member: 'member',
  ChannelMemberRole.admin: 'admin',
};

ChannelUserModel _$ChannelUserModelFromJson(Map<String, dynamic> json) =>
    ChannelUserModel(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$ChannelUserModelToJson(ChannelUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
    };

ChannelListModel _$ChannelListModelFromJson(Map<String, dynamic> json) =>
    ChannelListModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ChannelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$ChannelListModelToJson(ChannelListModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
    };
