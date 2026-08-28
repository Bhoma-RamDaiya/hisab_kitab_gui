import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileState extends Equatable {
  final ProfileModel? profileModel;
  final OrganizationRegistration? organizationRegistration;
  final List<OrganizationRegistrationResponse>? organizations;
  final OrganizationRegistrationResponse? selectedOrganization;
  final bool isLoading;
  final bool isOrganizationsLoading;
  final String? error;

  const ProfileState({
    this.profileModel,
    this.organizationRegistration,
    this.organizations,
    this.selectedOrganization,
    this.isLoading = false,
    this.isOrganizationsLoading = false,
    this.error,
  });

  ProfileState copyWith({
    ProfileModel? profileModel,
    OrganizationRegistration? organizationRegistration,
    List<OrganizationRegistrationResponse>? organizations,
    OrganizationRegistrationResponse? selectedOrganization,
    bool? isLoading,
    bool? isOrganizationsLoading,
    String? error,
  }) {
    return ProfileState(
      profileModel: profileModel ?? this.profileModel,
      organizationRegistration: organizationRegistration ?? this.organizationRegistration,
      organizations: organizations ?? this.organizations,
      selectedOrganization: selectedOrganization ?? this.selectedOrganization,
      isLoading: isLoading ?? this.isLoading,
      isOrganizationsLoading: isOrganizationsLoading ?? this.isOrganizationsLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    profileModel,
    organizationRegistration,
    organizations,
    selectedOrganization,
    isLoading,
    isOrganizationsLoading,
    error,
  ];
}