import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/search/bloc/search_bloc.dart';
import 'package:hisab_kitab/features/search/data/search_repository.dart';


class SearchModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<SearchRepository>(() =>SearchRepository(getIt<ApiClient>()) );
    getIt.registerFactory<SearchBloc>(() =>SearchBloc() );
  }
}