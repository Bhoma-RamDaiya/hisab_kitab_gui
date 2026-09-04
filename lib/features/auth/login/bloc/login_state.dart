import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/model/user_session.dart';


class LoginState extends Equatable {
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;
  final DropDownResponse? selectedGender;
  final DateTime? dateOfBirth;

  final UserSession? session;

  const LoginState({
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
    this.selectedGender,
    this.dateOfBirth,
    this.session,
  });

  LoginState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
    DropDownResponse? selectedGender,
    DateTime? dateOfBirth,
    UserSession? session,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
      selectedGender:
      selectedGender ?? this.selectedGender,
      dateOfBirth:
      dateOfBirth ?? this.dateOfBirth,
      session: session ?? this.session,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    errorMessage,
    isSuccess,
    selectedGender,
    dateOfBirth,
    session,
  ];
}