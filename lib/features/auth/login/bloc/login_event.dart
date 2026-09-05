import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';

sealed class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginRequested extends LoginEvent {
  final String identier;
  final String password;

  LoginRequested(this.identier, this.password);

  @override
  List<Object?> get props => [identier, password];
}

class SignupRequest extends LoginEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final DropDownResponse? gender;
  final DateTime ?dateObBirth;

  SignupRequest(
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.gender,
    this.dateObBirth,
  );

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    email,
    password,
    gender,
    dateObBirth,
  ];
}

class OnGenderChange extends LoginEvent {
  final DropDownResponse ?selectGender;
  OnGenderChange(this.selectGender,);
  @override
  List<Object?> get props => [selectGender,];
}
class OnDateOfBirthChange extends LoginEvent {
  final DateTime ?dateOfBirth;
  OnDateOfBirthChange(this.dateOfBirth,);
  @override
  List<Object?> get props => [dateOfBirth,];
}

class ClearLoginError extends LoginEvent {}

