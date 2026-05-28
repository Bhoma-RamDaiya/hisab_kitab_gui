import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_event.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_state.dart';
import 'package:hisab_kitab/model/user_session.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final ApiClient apiClient = ApiClient();

  LoginBloc() : super(const LoginState()) {
    on<LoginRequested>(_onLogin);
    on<SignupRequest>(_onSignUp);
    on<OnGenderChange>(onGenderValueChanged);
    on<OnDateOfBirthChange>(onDOBValueChanged);
    on<ClearLoginError>(_onClearError);
  }

  void _onClearError(ClearLoginError event, Emitter<LoginState> emit) {
    emit(state.copyWith(errorMessage: null));
  }

  onGenderValueChanged(OnGenderChange event, Emitter<LoginState> emit) {
    emit(state.copyWith(selectedGender: event.selectGender));
  }

  onDOBValueChanged(OnDateOfBirthChange event, Emitter<LoginState> emit) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  Future<void> _onLogin(LoginRequested event, Emitter<LoginState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final response = await apiClient.post(
        AppUrls.login,
        data: {"email": event.email, "password": event.password},
      );
      if (response.statusCode == 200) {
        final session = UserSession.fromJson(response.data['data']);
        emit(
          state.copyWith(
            isLoading: false,
            isSuccess: true,
            session: session,
          ),
        );
      } else {
        final errorMsg = response.data != null && response.data is Map
            ? (response.data['message'] ?? "Login failed")
            : "Login failed";
        emit(state.copyWith(isLoading: false, errorMessage: errorMsg.toString()));
      }
    } catch (e) {
      String errMsg = "Login failed";
      if (e is DioException) {
        final resData = e.response?.data;
        if (resData != null && resData is Map && resData.containsKey('message')) {
          errMsg = resData['message']?.toString() ?? errMsg;
        } else {
          errMsg = e.message ?? errMsg;
        }
      } else {
        errMsg = e.toString();
      }
      emit(state.copyWith(isLoading: false, errorMessage: errMsg));
    }
  }

  Future<void> _onSignUp(SignupRequest event, Emitter<LoginState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final response = await apiClient.post(
        AppUrls.signup,
        data: {
          "name": '${event.firstName} ${event.lastName}',
          "email": event.email,
          "username": event.email,
          "password": event.password,
          "dateOfBirth": event.dateObBirth?.toIso8601String(),
          'gender': (event.gender?.text)?.toUpperCase()
        },
      );

      if (response.statusCode == 200) {
        final session = UserSession.fromJson(response.data['data']);
        emit(
          state.copyWith(
            isLoading: false,
            isSuccess: true,
            session: session,
          ),
        );
      } else {
        final errorMsg = response.data != null && response.data is Map
            ? (response.data['message'] ?? "SignUp failed")
            : "SignUp failed";
        emit(state.copyWith(isLoading: false, errorMessage: errorMsg.toString()));
      }
    } catch (e) {
      String errMsg = "SignUp failed";
      if (e is DioException) {
        final resData = e.response?.data;
        if (resData != null && resData is Map && resData.containsKey('message')) {
          errMsg = resData['message']?.toString() ?? errMsg;
        } else {
          errMsg = e.message ?? errMsg;
        }
      } else {
        errMsg = e.toString();
      }
      emit(state.copyWith(isLoading: false, errorMessage: errMsg));
    }
  }
}
