import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class ChangeGraphTab extends DashboardEvent {
  final String activeTab;
  const ChangeGraphTab(this.activeTab);

  @override
  List<Object?> get props => [activeTab];
}

/// Fired once on screen load when userRole == 'super_admin'.
class LoadRegisteredOrganizations extends DashboardEvent {
  const LoadRegisteredOrganizations();
}

/// Fired when the Approve button is tapped on a row.
class ApproveOrganization extends DashboardEvent {
  final int registrationId;
  const ApproveOrganization(this.registrationId);

  @override
  List<Object?> get props => [registrationId];
}

/// Fired when the Reject button is tapped on a row.
class RejectOrganization extends DashboardEvent {
  final int registrationId;
  const RejectOrganization(this.registrationId);

  @override
  List<Object?> get props => [registrationId];
}