import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/membership_request/data/invitation_model.dart';
import 'package:hisab_kitab/features/membership_request/data/membership_request_repository.dart';

import 'membership_request_event.dart';
import 'membership_request_state.dart';

/// Handles Send / Cancel / Approve / Reject for membership requests.
/// Kept SEPARATE from SearchBloc — different job (request lifecycle,
/// not searching), and these actions get reused on screens that have
/// nothing to do with Search (Pending Requests, Sent Invitations).
///
/// Register as a FACTORY (like ProfileBloc/SearchBloc), not a global
/// singleton like OrganizationBloc — this doesn't need to survive
/// navigation, just live for whichever screen is using it.
class MembershipRequestBloc extends Bloc<MembershipRequestEvent, MembershipRequestState> {
  final MembershipRequestRepository _repository;

  MembershipRequestBloc(this._repository) : super(const MembershipRequestState()) {
    on<SendMembershipRequestEvent>(_onSend);
    on<CancelMembershipRequestEvent>(_onCancel);
    on<ApproveMembershipRequestEvent>(_onApprove);
    on<RejectMembershipRequestEvent>(_onReject);
    on<GetMembershipRequestEvent>(_onGet);
  }

  Future<void> _onSend(SendMembershipRequestEvent event, Emitter<MembershipRequestState> emit) async {
    emit(state.copyWith(loadingIds: {...state.loadingIds, event.requestModel.receiverUserId??0}, error: null));
    try {
      await _repository.sendRequest( event.requestModel,);
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestModel),
        pendingOverrides: {...state.pendingOverrides, event.requestModel.receiverUserId??0: true},
      ));
    } catch (e) {
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestModel.receiverUserId??0),
        error: e.toString(),
      ));
    }
  }

  Future<void> _onCancel(CancelMembershipRequestEvent event, Emitter<MembershipRequestState> emit) async {
    emit(state.copyWith(loadingIds: {...state.loadingIds, event.entityId}, error: null));
    try {
      await _repository.cancelRequest(entityId: event.entityId, organizationId: event.organizationId);
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.entityId),
        pendingOverrides: {...state.pendingOverrides, event.entityId: false},
      ));
    } catch (e) {
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.entityId),
        error: e.toString(),
      ));
    }
  }

  Future<void> _onApprove(ApproveMembershipRequestEvent event, Emitter<MembershipRequestState> emit) async {
    emit(state.copyWith(loadingIds: {...state.loadingIds, event.requestId}, error: null));
    try {
      await _repository.approveRequest(event.requestId);
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        requests: state.requests.where((r) => r.requestId != event.requestId).toList(),
      ));
      // The Pending-Requests screen (once built) should remove this
      // request from its own list on success — that list lives in a
      // different bloc, so handle that removal there via a
      // BlocListener on this bloc, same pattern as the Search screen
      // patch described in membership_request_repository.dart.
    } catch (e) {
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        error: e.toString(),
      ));
    }
  }

  Future<void> _onReject(RejectMembershipRequestEvent event, Emitter<MembershipRequestState> emit) async {
    emit(state.copyWith(loadingIds: {...state.loadingIds, event.requestId}, error: null));
    try {
      await _repository.rejectRequest(event.requestId);
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        requests: state.requests.where((r) => r.requestId != event.requestId).toList(),
      ));
    } catch (e) {
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        error: e.toString(),
      ));
    }
  }  Future<void> _onGet(GetMembershipRequestEvent event, Emitter<MembershipRequestState> emit) async {
    emit(state.copyWith(loadingIds: {...state.loadingIds, event.requestId}, error: null));
    try {
      final response = await _repository.getRequest(event.requestId);
      final rawList = (response.data['data'] as List<dynamic>?) ?? [];
      final requests = rawList
          .map((e) => InvitationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        requests: requests,
      ));
    } catch (e) {
      emit(state.copyWith(
        loadingIds: {...state.loadingIds}..remove(event.requestId),
        error: e.toString(),
      ));
    }
  }
}