import 'package:equatable/equatable.dart';

sealed class MembershipRequestEvent extends Equatable {
  const MembershipRequestEvent();
  @override
  List<Object?> get props => [];
}

/// entityId = SearchEntity.id (the user you're sending a request to).
class SendMembershipRequestEvent extends MembershipRequestEvent {
  final int entityId;
  final int? organizationId;
  const SendMembershipRequestEvent(this.entityId, {this.organizationId});
  @override
  List<Object?> get props => [entityId, organizationId];
}

class CancelMembershipRequestEvent extends MembershipRequestEvent {
  final int entityId;
  final int? organizationId;
  const CancelMembershipRequestEvent(this.entityId, {this.organizationId});
  @override
  List<Object?> get props => [entityId, organizationId];
}

/// requestId = the pending request's own id (from a Pending Requests
/// list, once that screen exists) — different from entityId above.
class ApproveMembershipRequestEvent extends MembershipRequestEvent {
  final int requestId;
  const ApproveMembershipRequestEvent(this.requestId);
  @override
  List<Object?> get props => [requestId];
}

class RejectMembershipRequestEvent extends MembershipRequestEvent {
  final int requestId;
  const RejectMembershipRequestEvent(this.requestId);
  @override
  List<Object?> get props => [requestId];
}