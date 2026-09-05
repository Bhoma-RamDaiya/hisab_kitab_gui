import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object?> get props => [];
}

class GetUserEvent extends ProfileEvent{}
class AddOrganizationEvent extends ProfileEvent{
  final OrganizationRegistration organizationRegistration;
  const AddOrganizationEvent(this.organizationRegistration);
  @override
  List<Object?> get props => [organizationRegistration];
}

class GetAllOrganizationsEvent extends ProfileEvent {}

class UpdateOrganizationEvent extends ProfileEvent {
  final OrganizationResponse organizationRegistrationResponse;
  const UpdateOrganizationEvent(this.organizationRegistrationResponse);
  @override
  List<Object?> get props => [organizationRegistrationResponse];
}

class SelectOrganizationEvent extends ProfileEvent {
  final OrganizationResponse? organization;
  const SelectOrganizationEvent(this.organization);
  @override
  List<Object?> get props => [organization];
}
