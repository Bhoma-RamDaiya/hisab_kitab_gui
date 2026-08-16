import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_event.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_state.dart';
import 'package:hisab_kitab/features/dashboard/repository/dashboard_repository.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository? dashboardRepository;

  // dashboardRepository is nullable because DashboardBloc is
  // also used for non-super_admin users where the org section
  // doesn't exist - they get null here and never fire the org events.
  DashboardBloc({this.dashboardRepository}) : super(DashboardState.initial()) {
    on<ChangeGraphTab>(_onChangeGraphTab);
    on<LoadRegisteredOrganizations>(_onLoadOrganizations);
    on<ApproveOrganization>(_onApprove);
    on<RejectOrganization>(_onReject);
  }

  void _onChangeGraphTab(ChangeGraphTab event, Emitter<DashboardState> emit) {
    emit(state.copyWith(activeTab: event.activeTab));
  }

  Future<void> _onLoadOrganizations(
      LoadRegisteredOrganizations event,
      Emitter<DashboardState> emit,
      ) async {
    if (dashboardRepository == null) return;
    emit(state.copyWith(orgListStatus: OrgListStatus.loading));
    try {
      final orgs = await dashboardRepository!.getAllRegisteredOrganizations();
      emit(state.copyWith(
        orgListStatus: OrgListStatus.success,
        organizations: orgs,
        clearOrgError: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        orgListStatus: OrgListStatus.failure,
        orgError: e.toString(),
      ));
    }
  }

  Future<void> _onApprove(ApproveOrganization event, Emitter<DashboardState> emit) async {
    if (dashboardRepository == null) return;
    emit(state.copyWith(actionInProgressId: event.registrationId));
    try {
      await dashboardRepository!.approveOrganization(event.registrationId);
      // Refresh the list after action so the approved row disappears
      final orgs = await dashboardRepository!.getAllRegisteredOrganizations();
      emit(state.copyWith(
        organizations: orgs,
        clearActionInProgress: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        orgError: e.toString(),
        clearActionInProgress: true,
      ));
    }
  }

  Future<void> _onReject(RejectOrganization event, Emitter<DashboardState> emit) async {
    if (dashboardRepository == null) return;
    emit(state.copyWith(actionInProgressId: event.registrationId));
    try {
      await dashboardRepository!.rejectOrganization(event.registrationId);
      final orgs = await dashboardRepository!.getAllRegisteredOrganizations();
      emit(state.copyWith(
        organizations: orgs,
        clearActionInProgress: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        orgError: e.toString(),
        clearActionInProgress: true,
      ));
    }
  }
}