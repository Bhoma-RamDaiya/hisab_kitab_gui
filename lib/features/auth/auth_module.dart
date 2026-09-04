import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_bloc.dart';
import 'package:hisab_kitab/features/auth/login/repository/auth_repository.dart';
import 'package:hisab_kitab/features/notifications/bloc/notification_bloc.dart';
import 'package:hisab_kitab/features/notifications/repository/notification_repository.dart';

class AuthModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerFactory<AuthRepository>(
          () => AuthRepository(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<AuthBloc>(
          () => AuthBloc(getIt<AuthRepository>()),
    );
    getIt.registerFactory<LoginBloc>(
          () => LoginBloc(getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<NotificationRepository>(
          () => NotificationRepository(getIt<ApiClient>()),
    );
    GetIt.I.registerLazySingleton<NotificationBloc>(
          () => NotificationBloc( repository: GetIt.I<NotificationRepository>()),
    );

  }
}