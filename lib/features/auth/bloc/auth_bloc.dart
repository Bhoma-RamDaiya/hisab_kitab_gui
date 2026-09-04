import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/network/session_manager.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';
import 'package:hisab_kitab/features/auth/login/repository/auth_repository.dart';
import 'package:hisab_kitab/features/notifications/bloc/notification_bloc.dart';
import 'package:hisab_kitab/features/notifications/bloc/notification_event.dart';
import 'package:hisab_kitab/features/notifications/data/save_device_token_request.dart';
import 'package:hisab_kitab/features/notifications/service/notification_service.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final NotificationService _notificationService = NotificationService();
  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<UserLoggedIn>(_onUserLoggedIn);
    on<UserLoggedOut>(_onUserLoggedOut);
  }

  Future<void> _onAppStarted(
      AppStarted event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());

    await SessionManager.instance.loadSession();

    final session =
        SessionManager.instance.session;

    if (session != null) {
      emit(AuthAuthenticated(session));
      await _notificationService.initialize(GetIt.I<NotificationBloc>());
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onUserLoggedIn(
      UserLoggedIn event,
      Emitter<AuthState> emit,
      ) async {
    await SessionManager.instance
        .saveSession(event.session);

    emit(AuthAuthenticated(event.session));
    print('========================================================== Auth bloc');
    await _notificationService.initialize(GetIt.I<NotificationBloc>());
  }

  Future<void> _onUserLoggedOut(UserLoggedOut event, Emitter<AuthState> emit) async {
    // session_manager.dart — add alongside the existing getters
    String?  refreshToken =SessionManager.instance.refreshToken;
    try {
      await authRepository.logout(refreshToken??''); // <- the actual API call you asked for
    } catch (_) {
      // even if the API call fails, still log the user out locally
    }
    await SessionManager.instance.clearSession();
    emit(AuthUnauthenticated());
  }
  // Future<void> _onUserLoggedOut(
  //     UserLoggedOut event,
  //     Emitter<AuthState> emit,
  //     ) async {
  //   await SessionManager.instance
  //       .clearSession();
  //
  //   emit(AuthUnauthenticated());
  // }
}