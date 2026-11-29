import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/membership_request/data/invitation_model.dart';

class MembershipRequestState extends Equatable {
  /// ids (entityId for send/cancel, requestId for approve/reject)
  /// currently mid-flight — lets a single card show its OWN spinner
  /// without a global isLoading blocking every other card in the list.
  final Set<int> loadingIds;

  /// entityId -> whether a request is now pending, after a successful
  /// send/cancel. The Search screen patches SearchEntity.requestPending
  /// with this so the card updates without needing a full re-search.
  final Map<int, bool> pendingOverrides;

  final List<InvitationModel> requests;

  final String? error;

  const MembershipRequestState({
    this.loadingIds = const {},
    this.pendingOverrides = const {},
    this.requests = const [],
    this.error,
  });

  bool isLoading(int id) => loadingIds.contains(id);

  /// Null = no change yet, use the original SearchEntity.requestPending.
  bool? pendingStatusFor(int entityId) => pendingOverrides[entityId];

  MembershipRequestState copyWith({
    Set<int>? loadingIds,
    Map<int, bool>? pendingOverrides,
    List<InvitationModel>? requests,
    String? error,
  }) {
    return MembershipRequestState(
      loadingIds: loadingIds ?? this.loadingIds,
      pendingOverrides: pendingOverrides ?? this.pendingOverrides,
      requests: requests ?? this.requests,
      error: error,
    );
  }

  @override
  List<Object?> get props => [loadingIds, pendingOverrides, requests, error];
}