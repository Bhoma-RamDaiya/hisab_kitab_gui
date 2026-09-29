import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/search/bloc/search_event.dart';
import 'package:hisab_kitab/features/search/bloc/search_state.dart';
import 'package:hisab_kitab/features/search/data/search_entity.dart';
import 'package:hisab_kitab/features/search/data/search_repository.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc()
      : super(
    SearchState(),
  ) {
    on<SearchTabChanged>(_ontabChanged);
    on<SearchQueryChanged>(_onQueryChanged);
  }

  final SearchRepository searchRepository = GetIt.I<SearchRepository>();

  _ontabChanged(SearchTabChanged event, Emitter<SearchState> emit) {
    emit(state.copyWith(activeTab: event.tab));
  }

  FutureOr<void> _onQueryChanged(SearchQueryChanged event, Emitter<SearchState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      // Read the CURRENT active organization at call time — null means
      // Personal mode (results/flags reflect personal connections
      // only); a real id means results/flags are scoped to that
      // organization. Read fresh on every query rather than once at
      // bloc construction, since the user can switch organizations
      // between searches without this bloc being recreated.
      final activeOrgId = GetIt.I<OrganizationBloc>().state.activeOrganization?.id;

      final response = await searchRepository.getSearchData(event.query, organizationId: activeOrgId);
      if (response.statusCode == 200) {
        emit(state.copyWith(results: SearchEntity.listFromJson(response.data['data'])));
      }
    } catch (e) {
      print('the error in _onQueryChanged $e');
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}