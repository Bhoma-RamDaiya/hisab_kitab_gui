import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';


import 'package:hisab_kitab/features/auth/login/bloc/login_event.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_state.dart';
import 'package:hisab_kitab/features/auth/login/repository/auth_repository.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc(this.authRepository) : super(const LoginState()) {
    on<LoginRequested>(_onLogin);
    on<SignupRequest>(_onSignUp);
    on<OnGenderChange>(_onGenderValueChanged);
    on<OnDateOfBirthChange>(_onDOBValueChanged);
    on<ClearLoginError>(_onClearError);
  }

  void _onClearError(ClearLoginError event, Emitter<LoginState> emit) {
    emit(state.copyWith(errorMessage: null));
  }

  void _onGenderValueChanged(OnGenderChange event, Emitter<LoginState> emit) {
    emit(state.copyWith(selectedGender: event.selectGender));
  }

  void _onDOBValueChanged(OnDateOfBirthChange event, Emitter<LoginState> emit) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  Future<void> _onLogin(LoginRequested event, Emitter<LoginState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final session = await authRepository.login(event.identier, event.password);
      emit(state.copyWith(isLoading: false, isSuccess: true, session: session));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: _extractErrorMessage(e)));
    }
  }

  Future<void> _onSignUp(SignupRequest event, Emitter<LoginState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final session = await authRepository.signup(
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        password: event.password,
        gender: event.gender?.text,
        dateOfBirth: event.dateObBirth,
      );
      emit(state.copyWith(isLoading: false, isSuccess: true, session: session));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: _extractErrorMessage(e)));
    }
  }

  /// Pulls a human-readable message out of a DioException's response
  /// body when possible, falling back to the exception's own message.
  String _extractErrorMessage(Object e) {
    if (e is DioException) {
      final resData = e.response?.data;
      if (resData is Map && resData.containsKey('message')) {
        return resData['message']?.toString() ?? 'Request failed';
      }
      return e.message ?? 'Request failed';
    }
    return e.toString();
  }
}
