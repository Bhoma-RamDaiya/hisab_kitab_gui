import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_event.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_state.dart';
import 'package:hisab_kitab/features/profile/data/profile_repostiory.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc()
      : super(
   ProfileState()
  ) {
    on<GetUserEvent>(_onUserRedirectToProfile);
  }
  final ProfileRepository profileRepository = GetIt.I<ProfileRepository>();
  _onUserRedirectToProfile (GetUserEvent event ,Emitter<ProfileState> emit  )async{
    emit(state.copyWith(isLoading: true));
    try {
   final response = await   profileRepository.getUserData();
      emit(state.copyWith(profileModel: ProfileModel.fromJson(response??Map<String,dynamic>()),isLoading: false));
    }catch(e){
      print(' Error in user get $e');
      // emit(
      //   state.copyWith(
      //     isLoading: false,
      //     error: e.toString(),
      //   ),
      // );
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

}