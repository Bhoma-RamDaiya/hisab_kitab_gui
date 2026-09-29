import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/network/local_storage/organization_storage.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/features/profile/data/profile_repostiory.dart';

import 'organization_event.dart';
import 'organization_global_state.dart';

/// App-wide active-organization + mode state.
///
/// Register as a LAZY SINGLETON and provide once at the app root, so
/// every screen (sidebar switcher, Profile, Dashboard, AppTopBar)
/// shares the exact same instance.
class OrganizationBloc extends Bloc<OrganizationEvent, OrganizationGlobalState> {
  final ProfileRepository _profileRepository;
  final OrganizationStorage _storage;

  OrganizationBloc(this._profileRepository, this._storage)
      : super(const OrganizationGlobalState()) {
    on<LoadOrganizationsEvent>(_onLoad);
    on<OrganizationSelectEvent>(_onSelect);
    on<SwitchToPersonalModeEvent>(_onSwitchToPersonal);
    on<ClearOrganizationEvent>(_onClear);
  }

  Future<void> _onLoad(LoadOrganizationsEvent event, Emitter<OrganizationGlobalState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      print('API-----------------------------------------------------------');
      final raw = await _profileRepository.getAllOrganizations();
      final organizations = (raw ?? [])
          .map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>))
          .toList();

      if (organizations.isEmpty) {
        emit(state.copyWith(
          organizations: organizations,
          isLoading: false,
          mode: AppMode.personal,
          clearActiveOrganization: true,
        ));
        return;
      }

      final savedMode = await _storage.getActiveMode();
      final savedOrgId = await _storage.getActiveOrganizationId();
      final restoredOrg = organizations.firstWhereOrNull((o) => o.id == savedOrgId);
      final selectedOrg = restoredOrg ?? organizations.first;

      // If the saved org is no longer valid (removed/revoked) but the
      // saved mode was Organization, fall back to Personal rather than
      // silently landing on some other org the user didn't choose.
      final resolvedMode = (savedMode == AppMode.organization && restoredOrg != null)
          ? AppMode.organization
          : AppMode.personal;

      if (selectedOrg.id != null) {
        await _storage.saveActiveOrganizationId(selectedOrg.id!);
      }
      await _storage.saveActiveMode(resolvedMode);

      emit(state.copyWith(
        organizations: organizations,
        activeOrganization: selectedOrg,
        mode: resolvedMode,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onSelect(OrganizationSelectEvent event, Emitter<OrganizationGlobalState> emit) async {
    if (event.organization.id != null) {
      await _storage.saveActiveOrganizationId(event.organization.id!);
    }
    await _storage.saveActiveMode(AppMode.organization);
    emit(state.copyWith(activeOrganization: event.organization, mode: AppMode.organization));
  }

  Future<void> _onSwitchToPersonal(
      SwitchToPersonalModeEvent event, Emitter<OrganizationGlobalState> emit) async {
    await _storage.saveActiveMode(AppMode.personal);
    emit(state.copyWith(mode: AppMode.personal));
  }

  Future<void> _onClear(ClearOrganizationEvent event, Emitter<OrganizationGlobalState> emit) async {
    await _storage.clear();
    emit(const OrganizationGlobalState());
  }
}