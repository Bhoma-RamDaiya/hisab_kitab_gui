import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/product/bloc/product_bloc.dart';
import 'package:hisab_kitab/features/product/data/product_repository.dart';

class ProductModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<ProductRepository>(
      () => ProductRepository(getIt<ApiClient>()),
    );
    getIt.registerFactory<ProductBloc>(
      () => ProductBloc(getIt<ProductRepository>()),
    );
  }
}
