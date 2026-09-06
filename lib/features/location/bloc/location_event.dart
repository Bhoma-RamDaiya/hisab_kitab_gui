import 'package:equatable/equatable.dart';

sealed class LocationEvent extends Equatable{
  const LocationEvent();
  @override
  List<Object?> get props => [];
}

class CountryEvent extends LocationEvent{}
class StateEvent extends LocationEvent{
  final int ? countryId;
 const  StateEvent(this.countryId);
  @override
  List<Object?> get props => [countryId];
}