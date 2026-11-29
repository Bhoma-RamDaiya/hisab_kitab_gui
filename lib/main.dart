import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/di/injector.dart';
import 'package:hisab_kitab/core/layout/bloc/app_drawer_bloc.dart';

import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/core/router/go_router_refresh_stream.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/firebase_options.dart';

import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/theme/theme_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'features/membership_request/bloc/membership_request_bloc.dart';
import 'features/notifications/bloc/notification_bloc.dart';

// Must be a top-level function (outside any class), required by Firebase
// for handling messages while the app is fully backgrounded/terminated.
@pragma('vm:entry-point')
Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  // Runs in a separate isolate — keep this lightweight.
  // If you're only sending "notification" type messages (title/body),
  // Android/iOS show these automatically and you don't need logic here.
  // Add logic here only if you send data-only messages that need
  // custom handling while the app is backgrounded.
  debugPrint('Background message received: ${message.messageId}');
}
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  usePathUrlStrategy();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  await setupInjector();


  // final authBloc = AuthBloc();
  // authBloc.add(AppStarted());
  final authBloc = getIt<AuthBloc>();
  authBloc.add(AppStarted());
  final notificationBloc = getIt<NotificationBloc>();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(
          value: authBloc,
        ),
        BlocProvider<NotificationBloc>.value(
          value: notificationBloc,
        ),
        BlocProvider(create: (_) => AppDrawerBloc()..add(InitializeDrawer(  userRole:'',
          userName: ''))),
        BlocProvider<ThemeBloc>(
          create: (_) => ThemeBloc(),
        ),
        BlocProvider<LayoutBloc>(
          create: (_) => LayoutBloc(),
        ),
        BlocProvider<OrganizationBloc>.value(
          value: getIt<OrganizationBloc>(),
        ),
        BlocProvider<MembershipRequestBloc>.value(
          value: getIt<MembershipRequestBloc>(),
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
      // initialLocation: AppRoutes.dashboard,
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

        // return null;
      },

      routes: appRoutes,
    );
  }
  @override
  Widget build(BuildContext context) {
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
