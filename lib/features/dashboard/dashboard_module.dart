import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';

import 'bloc/dashboard_bloc.dart';

class DashboardModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<DashboardBloc>(() => DashboardBloc());
  }
}