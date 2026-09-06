import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';

import 'package:hisab_kitab/features/location/repository/location_repository.dart';

import 'bloc/location_bloc.dart';

class LocationModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<LocationRepository>(
          () => LocationRepository(getIt<ApiClient>()),
    );
    getIt.registerFactory<LocationBloc>(
          () => LocationBloc(),
    );
  }
}