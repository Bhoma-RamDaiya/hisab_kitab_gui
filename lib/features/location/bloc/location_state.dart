import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';

class LocationState extends Equatable {
  final bool isLoading;
  final List<DropDownResponse> countries;
  final List<DropDownResponse> states;
  final String? error;

  const LocationState({
    this.isLoading = false,
    this.countries = const [],
    this.states = const [],
    this.error,
  });

  LocationState copyWith({
    bool? isLoading,
    List<DropDownResponse>? countries,
    List<DropDownResponse>? states,
    String? error,
  }) {
    return LocationState(
      isLoading: isLoading ?? this.isLoading,
      countries: countries ?? this.countries,
      states: states ?? this.states,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, countries, states, error];
}