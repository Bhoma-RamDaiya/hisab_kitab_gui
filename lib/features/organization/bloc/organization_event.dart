import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

sealed class OrganizationEvent extends Equatable {
  const OrganizationEvent();
  @override
  List<Object?> get props => [];
}

/// Fetches the user's organizations and restores the previously active
/// org + mode. Dispatch once after login / on session restore.
class LoadOrganizationsEvent extends OrganizationEvent {
  const LoadOrganizationsEvent();
}

/// User picked an organization — from the sidebar switcher, the Profile
/// dropdown, or the Dashboard dropdown. Selecting an organization always
/// also switches mode to AppMode.organization — picking one implies you
/// want to be working inside it.
class OrganizationSelectEvent extends OrganizationEvent {
  final OrganizationResponse organization;
  const OrganizationSelectEvent(this.organization);
  @override
  List<Object?> get props => [organization];
}

/// User chose "Personal" from the switcher. This does NOT clear
/// activeOrganization — it stays remembered so switching back to
/// Organization mode later doesn't require re-picking from scratch.
/// Only `mode` changes; screens/interceptors should gate on
/// `state.isInOrganizationContext`, not on activeOrganization being
/// non-null, so Personal mode reliably shows no org data.
class SwitchToPersonalModeEvent extends OrganizationEvent {
  const SwitchToPersonalModeEvent();
}

/// Dispatch on logout so the next login on this device starts clean.
class ClearOrganizationEvent extends OrganizationEvent {
  const ClearOrganizationEvent();
}