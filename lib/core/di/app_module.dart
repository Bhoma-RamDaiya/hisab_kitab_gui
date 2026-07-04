import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/di/injectable_module.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/core/network/auth_interceptor.dart';
import 'package:hisab_kitab/core/network/session_manager.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';

class AppModule implements InjectableModule {
  @override
  void register(GetIt getIt) {
    getIt.registerLazySingleton<SessionManager>(() => SessionManager.instance);

    getIt.registerLazySingleton<Dio>(() {
      final dio = Dio(BaseOptions(baseUrl: AppUrls.baseUrl, /* ... */));
      dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
      dio.interceptors.add(AuthInterceptor(dio));
      return dio;
    });

    getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));
    // we can register here also if we want
    // getIt.registerLazySingleton<AuthRepository>(
    //       () => AuthRepository(getIt<ApiClient>()),
    // );
    // getIt.registerLazySingleton<AuthBloc>(() => AuthBloc());
  }
}