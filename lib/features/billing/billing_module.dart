import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_bloc.dart';

class BillingModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<BillingBloc>(() => BillingBloc());
  }
}