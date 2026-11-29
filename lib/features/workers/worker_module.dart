import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_bloc.dart';
import 'package:hisab_kitab/features/workers/data/worker_repository.dart';

class WorkerModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<WorkerRepository>(
          () => WorkerRepository(getIt<ApiClient>()),
    );
    getIt.registerFactory<WorkerBloc>(
          () => WorkerBloc(getIt<WorkerRepository>()),
    );
  }
}