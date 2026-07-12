import 'package:equatable/equatable.dart';

/// Plain Dart entity. No Firebase dependencies.
class UserEntity extends Equatable {
  final String uid;
  final String email;
  final String? name;
  final String? role; // 'student' or 'admin'
  final bool? isVerified;
  final String? profileImageUrl;
  final List<String>? skills;

  const UserEntity({
    required this.uid,
    required this.email,
    this.name,
    this.role,
    this.isVerified,
    this.profileImageUrl,
    this.skills,
  });
  @override
  List<Object?> get props => [uid, email, name, role, isVerified];
}
