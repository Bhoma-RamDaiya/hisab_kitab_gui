import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/core/router/go_router_refresh_stream.dart';

import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';

import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/theme/theme_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final authBloc = AuthBloc();

  authBloc.add(AppStarted());

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(
          value: authBloc,
        ),
        BlocProvider<ThemeBloc>(
          create: (_) => ThemeBloc(),
        ),
      ],
      child: MyApp(authBloc: authBloc),
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthBloc authBloc;

  const MyApp({
    super.key,
    required this.authBloc,
  });

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: AppRoutes.splash,

      refreshListenable:
      GoRouterRefreshStream(authBloc.stream),

      redirect: (context, state) {
        final authState = authBloc.state;

        final isLoginRoute =
            state.fullPath == AppRoutes.login;

        final isSplashRoute =
            state.fullPath == AppRoutes.splash;

        /// While checking session
        if (authState is AuthLoading ||
            authState is AuthInitial) {
          return isSplashRoute
              ? null
              : AppRoutes.splash;
        }

        /// User authenticated
        if (authState is AuthAuthenticated) {
          if (isLoginRoute ||
              isSplashRoute) {
            return AppRoutes.dashboard;
          }
        }

        /// User not authenticated
        if (authState is AuthUnauthenticated) {
          if (!isLoginRoute) {
            return AppRoutes.login;
          }
        }

        return null;
      },

      routes: appRoutes,
    );

    return BlocBuilder<ThemeBloc, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          title: 'HisabKitab ERP',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
        );
      },
    );
  }
}