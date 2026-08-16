import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileState extends Equatable {
  final ProfileModel? profileModel;
  final OrganizationRegistration? organizationRegistration;
  final bool isLoading;
  final String? error;

  const ProfileState({
    this.profileModel,
    this.organizationRegistration,
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    ProfileModel? profileModel,
    OrganizationRegistration? organizationRegistration,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profileModel: profileModel ?? this.profileModel,
      organizationRegistration: organizationRegistration ?? this.organizationRegistration,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    profileModel,
    organizationRegistration,
    isLoading,
    error,
  ];
}