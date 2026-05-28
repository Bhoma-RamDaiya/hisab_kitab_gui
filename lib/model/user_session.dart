import 'package:equatable/equatable.dart';

class UserSession  extends Equatable{
  final String accessToken;
  final String refreshToken;
  final num userId;
  final String userRole;
  final String userName;

  UserSession({
    required this.accessToken,
    required this.refreshToken,
    required this.userId,
    required this.userRole,
    required this.userName,
  });

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'userId': userId,
      'userRole': userRole,
      'userName': userName,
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
      userName: json['userName'] ?? '',
    );
  }

  UserSession copyWith({
    String? accessToken,
    String? refreshToken,
    num? userId,
    String? userRole,
    String? userName,
  }) {
    return UserSession(
      accessToken:
      accessToken ?? this.accessToken,
      refreshToken:
      refreshToken ?? this.refreshToken,
      userId: userId ?? this.userId,
      userRole: userRole ?? this.userRole,
      userName: userName ?? this.userName,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    accessToken,
    refreshToken,
    userId,
    userName,
    userName,
  ];
}