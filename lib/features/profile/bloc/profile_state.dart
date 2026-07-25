import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileState extends Equatable {
  final ProfileModel? profileModel;
  final bool isLoading;
  final String? error;

  const ProfileState({
    this.profileModel,
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    ProfileModel? profileModel,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profileModel: profileModel ?? this.profileModel,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    profileModel,
    isLoading,
    error,
  ];
}