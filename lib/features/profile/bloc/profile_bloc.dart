import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_event.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_state.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/features/profile/data/profile_repostiory.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc()
      : super(
   ProfileState()
  ) {
    on<GetUserEvent>(_onUserRedirectToProfile);
    on<AddOrganizationEvent>(_onAddOrganization);
    on<GetAllOrganizationsEvent>(_onGetAllOrganizations);
    on<UpdateOrganizationEvent>(_onUpdateOrganization);
    on<SelectOrganizationEvent>(_onSelectOrganization);
    on<OnStateChanged>(_onStateChanged);
    on<OnCountryChanged>(_onCountryChanged);
  }
  
  void _onSelectOrganization(SelectOrganizationEvent event, Emitter<ProfileState> emit) {
    emit(state.copyWith(selectedOrganization: event.organization));
  }
  final ProfileRepository profileRepository = GetIt.I<ProfileRepository>();
  _onUserRedirectToProfile (GetUserEvent event ,Emitter<ProfileState> emit  )async{
    emit(state.copyWith(isLoading: true));
    try {
   final response = await   profileRepository.getUserData();
      emit(state.copyWith(profileModel: ProfileModel.fromJson(response??Map<String,dynamic>()),isLoading: false));
    }catch(e){
      print(' Error in user get $e');
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  _onAddOrganization(AddOrganizationEvent event , Emitter<ProfileState>emit) async{
    emit(state.copyWith(isLoading: true));
    try{
    final response =  profileRepository.addOrganization(event.organizationRegistration);

    } catch(e){
      print(' Error in user get $e');
    }finally{
      emit(state.copyWith(isLoading: false));
    }
  }

  _onGetAllOrganizations(GetAllOrganizationsEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isOrganizationsLoading: true));
    try {
      final response = await profileRepository.getAllOrganizations();
      if (response != null) {
        final organizations = response.map((e) => OrganizationResponse.fromJson(e as Map<String, dynamic>)).toList();
        emit(state.copyWith(organizations: organizations, isOrganizationsLoading: false));
      } else {
        emit(state.copyWith(isOrganizationsLoading: false));
      }
    } catch (e) {
      print(' Error in get all organizations: $e');
      emit(state.copyWith(isOrganizationsLoading: false, error: e.toString()));
    }
  }

  _onUpdateOrganization(UpdateOrganizationEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      await profileRepository.updateOrganization(event.organizationRegistrationResponse);
      add(GetAllOrganizationsEvent()); // Refresh list
    } catch (e) {
      print(' Error in update organization: $e');
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
  _onCountryChanged(OnCountryChanged event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(selectedCountry: event.selectedCountry));
  } _onStateChanged(OnStateChanged event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(selectedState: event.selectedState));
  }
}