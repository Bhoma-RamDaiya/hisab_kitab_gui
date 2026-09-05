import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/features/search/bloc/search_event.dart';
import 'package:hisab_kitab/features/search/bloc/search_state.dart';
import 'package:hisab_kitab/features/search/data/search_repository.dart';
class SearchBloc extends Bloc<SearchEvent,SearchState > {
  SearchBloc()
      : super(
      SearchState()
  ) {on<SearchTabChanged>(_ontabChanged);
    on<SearchQueryChanged>(_onQueryChanged);
  }

  final SearchRepository searchRepository = GetIt.I<SearchRepository>();

  _ontabChanged (SearchTabChanged event ,Emitter<SearchState> emit  ){
    emit(state.copyWith(activeTab:event.tab ));
  }

  FutureOr<void> _onQueryChanged(SearchQueryChanged event, Emitter<SearchState> emit) async {
    emit(state.copyWith(isLoading: true));
try{
final response = await  searchRepository.getSearchData(event.query);
if(response != null){
  print(' the response is ${response}');
}
} catch(e){
  print(e);
}

  }
}