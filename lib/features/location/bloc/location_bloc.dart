import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/core/di/injector.dart';
import 'package:hisab_kitab/features/location/bloc/location_event.dart';
import 'package:hisab_kitab/features/location/bloc/location_state.dart';
import 'package:hisab_kitab/features/location/repository/location_repository.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc():super(LocationState()){
    on<CountryEvent>(_fetchCountryData);
    on<StateEvent>(_fetchStateData);
  }
final LocationRepository locationRepository = getIt<LocationRepository>();
  _fetchCountryData(CountryEvent event, Emitter<LocationState> emit) async{
    emit(state.copyWith(isLoading: true));
    try{
      final response = await locationRepository.getCountryList();
      if(response.statusCode==200){
        final responseList = DropDownResponse.fromdecodedJsonList(response.data['data']);
        emit(state.copyWith(isLoading: false, countries: responseList));
      }

    }catch(e){
      print('The Error in _fetchCountryData  ${e.toString()}');
    } finally {
      emit(state.copyWith(isLoading: false));
    }

  }
  _fetchStateData(StateEvent event, Emitter<LocationState> emit) async{
    emit(state.copyWith(isLoading: true));
    try{
      final response = await locationRepository.getStateList(event.countryId);
      if(response.statusCode==200){
        final responseList = DropDownResponse.fromdecodedJsonList(response.data['data']);
        emit(state.copyWith(isLoading: false, states: responseList));
      }

    }catch(e){
      print('The Error in _fetchCountryData  ${e.toString()}');
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}