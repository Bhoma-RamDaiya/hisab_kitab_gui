import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

/// Which context the user is currently viewing the app in.
/// Personal = no organization data anywhere, regardless of role.
/// Organization = the active organization's role-driven view.
enum AppMode { personal, organization }

class OrganizationGlobalState extends Equatable {
  final List<OrganizationResponse> organizations;
  final OrganizationResponse? activeOrganization;
  final AppMode mode;
  final bool isLoading;
  final String? error;

  const OrganizationGlobalState({
    this.organizations = const [],
    this.activeOrganization,
    this.mode = AppMode.personal,
    this.isLoading = false,
    this.error,
  });

  /// True once the user belongs to at least one organization (owner or
  /// member). A brand-new user with none yet is a normal state — check
  /// this instead of assuming every user has an organization, so
  /// org-only screens/widgets (including the switcher itself) can hide
  /// themselves cleanly.
  bool get hasOrganization => organizations.isNotEmpty;

  /// Convenience — true only when BOTH the mode is Organization AND an
  /// org is actually selected. Use this (not `mode` alone) to decide
  /// whether to scope API calls / show org-only screens, since mode can
  /// technically be Organization with a stale/null activeOrganization
  /// right after a logout race or a removed membership.
  bool get isInOrganizationContext => mode == AppMode.organization && activeOrganization != null;

  OrganizationGlobalState copyWith({
    List<OrganizationResponse>? organizations,
    OrganizationResponse? activeOrganization,
    AppMode? mode,
    bool? isLoading,
    String? error,
    bool clearActiveOrganization = false,
  }) {
    return OrganizationGlobalState(
      organizations: organizations ?? this.organizations,
      activeOrganization:
      clearActiveOrganization ? null : (activeOrganization ?? this.activeOrganization),
      mode: mode ?? this.mode,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [organizations, activeOrganization, mode, isLoading, error];
}