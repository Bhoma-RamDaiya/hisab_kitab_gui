import 'package:flutter_bloc/flutter_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardState.initial()) {
    on<ChangeGraphTab>((event, emit) {
      emit(state.copyWith(activeTab: event.activeTab));
    });
  }
}
