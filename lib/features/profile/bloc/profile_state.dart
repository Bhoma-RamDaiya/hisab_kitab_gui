import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileState extends Equatable {
  final ProfileModel? profileModel;
  final OrganizationRegistration? organizationRegistration;
  final List<OrganizationResponse>? organizations;
  final OrganizationResponse? selectedOrganization;
  final bool isLoading;
  final bool isOrganizationsLoading;
  final String? error;
final DropDownResponse ? selectedCountry;
final DropDownResponse ? selectedState;
  const ProfileState({
    this.profileModel,
    this.organizationRegistration,
    this.organizations,
    this.selectedOrganization,
    this.isLoading = false,
    this.isOrganizationsLoading = false,
    this.error,
    this.selectedCountry,
    this.selectedState,
  });

  ProfileState copyWith({
    ProfileModel? profileModel,
    OrganizationRegistration? organizationRegistration,
    List<OrganizationResponse>? organizations,
    OrganizationResponse? selectedOrganization,
    bool? isLoading,
    bool? isOrganizationsLoading,
    String? error,
    DropDownResponse? selectedCountry,
    DropDownResponse? selectedState,
  }) {
    return ProfileState(
      profileModel: profileModel ?? this.profileModel,
      organizationRegistration: organizationRegistration ?? this.organizationRegistration,
      organizations: organizations ?? this.organizations,
      selectedOrganization: selectedOrganization ?? this.selectedOrganization,
      isLoading: isLoading ?? this.isLoading,
      isOrganizationsLoading: isOrganizationsLoading ?? this.isOrganizationsLoading,
      error: error,
      selectedCountry: selectedCountry??this.selectedCountry,
      selectedState: selectedState??this.selectedState,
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
    selectedCountry,
    selectedState,
  ];
}