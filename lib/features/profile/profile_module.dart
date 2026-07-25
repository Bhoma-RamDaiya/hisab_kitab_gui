import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_bloc.dart';
import 'package:hisab_kitab/features/profile/data/profile_repostiory.dart';


class ProfileModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<ProfileRepository>(() =>ProfileRepository(getIt<ApiClient>()) );
    getIt.registerFactory<ProfileBloc>(() =>ProfileBloc() );
  }
}