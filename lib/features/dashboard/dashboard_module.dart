import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/dashboard/repository/dashboard_repository.dart';

import 'bloc/dashboard_bloc.dart';

class DashboardModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerLazySingleton<DashboardRepository>(
          () => DashboardRepository(getIt<ApiClient>()),
    );
    getIt.registerFactory<DashboardBloc>(() => DashboardBloc(dashboardRepository: getIt<DashboardRepository>()));
  }
}