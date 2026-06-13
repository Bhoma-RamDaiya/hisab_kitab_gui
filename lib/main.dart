import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/layout/bloc/app_drawer_bloc.dart';

import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/core/router/go_router_refresh_stream.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';

import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/theme/theme_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  final authBloc = AuthBloc();

  authBloc.add(AppStarted());

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(
          value: authBloc,
        ),
        BlocProvider(create: (_) => AppDrawerBloc()..add(InitializeDrawer(  userRole:'',
          userName: ''))),
        BlocProvider<ThemeBloc>(
          create: (_) => ThemeBloc(),
        ),
        BlocProvider<LayoutBloc>(
          create: (_) => LayoutBloc(),
        ),
      ],
      child: MyApp(authBloc: authBloc),
    ),
  );
}

class MyApp extends StatefulWidget {
  final AuthBloc authBloc;

  const MyApp({
    super.key,
    required this.authBloc,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter router;
  @override
  void initState() {
    super.initState();
    initializeRouter();
  }
  initializeRouter(){
    router = GoRouter(
      initialLocation: AppRoutes.splash,
      refreshListenable:
      GoRouterRefreshStream(widget.authBloc.stream),

      redirect: (context, state) {
        final publicRoutes = {
          AppRoutes.login,
          AppRoutes.signup,
        };

        final authState = widget.authBloc.state;

        final currentRoute = state.matchedLocation;

        final isLoginRoute =
            currentRoute == AppRoutes.login;

        final isSplashRoute =
            currentRoute == AppRoutes.splash;

        if (authState is AuthLoading ||
            authState is AuthInitial) {
          return isSplashRoute
              ? null
              : AppRoutes.splash;
        }

        if (authState is AuthAuthenticated) {
          if (isLoginRoute || isSplashRoute) {
            return AppRoutes.dashboard;
          }
        }

        if (authState is AuthUnauthenticated) {
          final isPublicRoute =
          publicRoutes.contains(currentRoute);

          if (!isPublicRoute) {
            return AppRoutes.login;
          }
        }

        return null;
      },

      routes: appRoutes,
    );
  }
  @override
  Widget build(BuildContext context) {
    // final GoRouter router = GoRouter(
    //   initialLocation: AppRoutes.splash,
    //
    //   refreshListenable:
    //   GoRouterRefreshStream(widget.authBloc.stream),
    //
    //   redirect: (context, state) {
    //     final publicRoutes = {
    //       AppRoutes.login,
    //       AppRoutes.signup,
    //     };
    //     final authState = widget.authBloc.state;
    //
    //     final isLoginRoute =
    //         state.fullPath == AppRoutes.login;
    //
    //     final isSplashRoute =
    //         state.fullPath == AppRoutes.splash;
    //
    //     /// While checking session
    //     if (authState is AuthLoading ||
    //         authState is AuthInitial) {
    //       return isSplashRoute
    //           ? null
    //           : AppRoutes.splash;
    //     }
    //
    //     /// User authenticated
    //     if (authState is AuthAuthenticated) {
    //       if (isLoginRoute ||
    //           isSplashRoute) {
    //         return AppRoutes.dashboard;
    //       }
    //     }
    //
    //     /// User not authenticated
    //     if (authState is AuthUnauthenticated) {
    //       final isPublicRoute =
    //       publicRoutes.contains(state.fullPath);
    //
    //       if (!isPublicRoute) {
    //         return AppRoutes.login;
    //       }
    //     }
    //
    //     return null;
    //   },
    //
    //   routes: appRoutes,
    // );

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
