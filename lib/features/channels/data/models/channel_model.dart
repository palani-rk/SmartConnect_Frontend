import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/channel_entity.dart';

part 'channel_model.g.dart';

@JsonSerializable()
class ChannelModel {
  const ChannelModel({
    required this.id,
    required this.name,
    required this.organizationId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    this.status = ChannelStatus.active,
    this.lastMessage,
    this.lastMessageAt,
    this.unreadCount = 0,
    this.memberCount = 0,
    this.members = const [],
  });

  final String id;
  final String name;
  final String? description;
  final ChannelStatus status;
  final String organizationId;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final int unreadCount;
  final int memberCount;
  final List<ChannelMemberModel> members;

  factory ChannelModel.fromJson(Map<String, dynamic> json) {
    return ChannelModel(
      id: json['id'] as String,
      name: json['name'] as String,
      organizationId: json['organizationId'] as String,
      createdBy: json['createdBy'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      description: json['description'] as String?,
      status: json['status'] != null
          ? ChannelStatus.values.firstWhere(
              (e) => e.name == json['status'],
              orElse: () => ChannelStatus.active,
            )
          : ChannelStatus.active,
      members: json['memberships'] != null
          ? (json['memberships'] as List)
              .map((m) => ChannelMemberModel.fromJson(m as Map<String, dynamic>))
              .toList()
          : [],
      memberCount: json['memberships']?.length ?? 0,
    );
  }

  Map<String, dynamic> toJson() => _$ChannelModelToJson(this);

  ChannelEntity toEntity() => ChannelEntity(
        id: id,
        name: name,
        description: description,
        status: status,
        organizationId: organizationId,
        createdBy: createdBy,
        createdAt: createdAt,
        updatedAt: updatedAt,
        lastMessage: lastMessage,
        lastMessageAt: lastMessageAt,
        unreadCount: unreadCount,
        memberCount: memberCount,
        members: members.map((member) => member.toEntity()).toList(),
      );
}

@JsonSerializable()
class ChannelMemberModel {
  const ChannelMemberModel({
    required this.id,
    required this.user,
    required this.role,
    required this.joinedAt,
  });

  final String id;
  final ChannelUserModel user;
  final ChannelMemberRole role;
  final DateTime joinedAt;

  factory ChannelMemberModel.fromJson(Map<String, dynamic> json) {
    return ChannelMemberModel(
      id: json['id'] as String,
      user: ChannelUserModel.fromJson(json['user'] as Map<String, dynamic>),
      role: ChannelMemberRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => ChannelMemberRole.member,
      ),
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => _$ChannelMemberModelToJson(this);

  ChannelMemberEntity toEntity() => ChannelMemberEntity(
        id: id,
        user: user.toEntity(),
        role: role,
        joinedAt: joinedAt,
      );
}

@JsonSerializable()
class ChannelUserModel {
  const ChannelUserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;

  factory ChannelUserModel.fromJson(Map<String, dynamic> json) {
    return ChannelUserModel(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() => _$ChannelUserModelToJson(this);

  ChannelUserEntity toEntity() => ChannelUserEntity(
        id: id,
        firstName: firstName,
        lastName: lastName,
        email: email,
      );
}

@JsonSerializable()
class ChannelListModel {
  const ChannelListModel({
    required this.data,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  final List<ChannelModel> data;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  factory ChannelListModel.fromJson(Map<String, dynamic> json) {
    return ChannelListModel(
      data: (json['data'] as List)
          .map((channel) => ChannelModel.fromJson(channel as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
      page: json['page'] as int,
      limit: json['limit'] as int,
      totalPages: json['totalPages'] as int,
    );
  }

  Map<String, dynamic> toJson() => _$ChannelListModelToJson(this);

  ChannelListEntity toEntity() => ChannelListEntity(
        data: data.map((channel) => channel.toEntity()).toList(),
        total: total,
        page: page,
        limit: limit,
        totalPages: totalPages,
      );
}