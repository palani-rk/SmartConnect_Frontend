import 'package:equatable/equatable.dart';

class ChannelEntity extends Equatable {
  const ChannelEntity({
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
  final List<ChannelMemberEntity> members;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        status,
        organizationId,
        createdBy,
        createdAt,
        updatedAt,
        lastMessage,
        lastMessageAt,
        unreadCount,
        memberCount,
        members,
      ];
}

enum ChannelStatus { active, archived }

class ChannelMemberEntity extends Equatable {
  const ChannelMemberEntity({
    required this.id,
    required this.user,
    required this.role,
    required this.joinedAt,
  });

  final String id;
  final ChannelUserEntity user;
  final ChannelMemberRole role;
  final DateTime joinedAt;

  @override
  List<Object?> get props => [id, user, role, joinedAt];
}

enum ChannelMemberRole { member, admin }

class ChannelUserEntity extends Equatable {
  const ChannelUserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props => [id, firstName, lastName, email];
}

class ChannelListEntity extends Equatable {
  const ChannelListEntity({
    required this.data,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  final List<ChannelEntity> data;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  bool get hasMorePages => page < totalPages;

  @override
  List<Object?> get props => [data, total, page, limit, totalPages];
}