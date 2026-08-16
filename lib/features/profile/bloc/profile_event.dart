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