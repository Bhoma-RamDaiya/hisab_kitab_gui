import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/model/user_session.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AppStarted extends AuthEvent {}

class UserLoggedIn extends AuthEvent {
  final UserSession session;

  const UserLoggedIn(this.session);

  @override
  List<Object?> get props => [session];
}

class UserLoggedOut extends AuthEvent {}