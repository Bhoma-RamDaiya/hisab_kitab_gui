import 'package:equatable/equatable.dart';

class UserSession extends Equatable {
  final String accessToken;
  final String refreshToken;
  final num userId;
  final String userRole;
  final String userName;
  final String name;
  final bool hasOrganization;

  UserSession({
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
    required this.userRole,
    required this.userName,
    required this.name,
    this.hasOrganization = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'userId': userId,
      'userRole': userRole,
      'username': userName,
      'name': name,
      'hasOrganization': hasOrganization,
    };
  }

  factory UserSession.fromJson(
      Map<String, dynamic> json,
      ) {
    return UserSession(
      accessToken: json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      userId: json['userId'] ?? '',
      userRole: json['userRole'] ?? '',
      userName: json['username'] ?? '',
      name: json['name'] ?? '',
      hasOrganization: json['hasOrganization'] as bool? ?? false,
    );
  }

  UserSession copyWith({
    String? accessToken,
    String? refreshToken,
    num? userId,
    String? userRole,
    String? userName,
    String? name,
    bool? hasOrganization,
  }) {
    return UserSession(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      userId: userId ?? this.userId,
      userRole: userRole ?? this.userRole,
      userName: userName ?? this.userName,
      name: name ?? this.name,
      hasOrganization: hasOrganization ?? this.hasOrganization,
    );
  }

  @override
  List<Object?> get props => [
    accessToken,
    refreshToken,
    userId,
    userRole,
    userName,
    name,
    hasOrganization,
  ];
}