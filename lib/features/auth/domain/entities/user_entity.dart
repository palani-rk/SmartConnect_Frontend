import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String? fullName;
  final String role;
  final String? organizationId;
  final DateTime? lastLogin;
  final DateTime? createdAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.fullName,
    required this.role,
    this.organizationId,
    this.lastLogin,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        firstName,
        lastName,
        fullName,
        role,
        organizationId,
        lastLogin,
        createdAt,
      ];

  bool get isSuperAdmin => role == 'super_admin';
  bool get isOrgAdmin => role == 'org_admin';
  bool get isOrgUser => role == 'org_user';
  bool get isClient => role == 'client';

  String get displayName => 
    (fullName?.isNotEmpty ?? false) ? fullName! : '$firstName $lastName';
}