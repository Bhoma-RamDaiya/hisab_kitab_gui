import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';

enum OrgListStatus { initial, loading, success, failure }

class DashboardState extends Equatable {
  final String activeTab;

  // Organization registration section - only populated for super_admin
  final OrgListStatus orgListStatus;
  final List<OrganizationRegistrationResponse> organizations;
  final String? orgError;

  // Per-row action state - tracks which registrationId is
  // currently being approved/rejected so the row can show a loader
  final int? actionInProgressId;

  const DashboardState({
    required this.activeTab,
    this.orgListStatus = OrgListStatus.initial,
    this.organizations = const [],
    this.orgError,
    this.actionInProgressId,
  });

  factory DashboardState.initial() {
    return const DashboardState(activeTab: 'Revenue');
  }

  DashboardState copyWith({
    String? activeTab,
    OrgListStatus? orgListStatus,
    List<OrganizationRegistrationResponse>? organizations,
    String? orgError,
    int? actionInProgressId,
    bool clearActionInProgress = false,
    bool clearOrgError = false,
  }) {
    return DashboardState(
      activeTab: activeTab ?? this.activeTab,
      orgListStatus: orgListStatus ?? this.orgListStatus,
      organizations: organizations ?? this.organizations,
      orgError: clearOrgError ? null : (orgError ?? this.orgError),
      actionInProgressId: clearActionInProgress ? null : (actionInProgressId ?? this.actionInProgressId),
    );
  }

  @override
  List<Object?> get props => [
    activeTab,
    orgListStatus,
    organizations,
    orgError,
    actionInProgressId,
  ];
}