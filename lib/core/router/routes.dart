import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/di/injector.dart';
import 'package:hisab_kitab/core/layout/app_shell.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/core/router/route_binding.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_bloc.dart';
import 'package:hisab_kitab/features/auth/login/view/login.dart';
import 'package:hisab_kitab/features/auth/login/view/sign_up_screens.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_bloc.dart';
import 'package:hisab_kitab/features/billing/view/billing_list_view.dart';
import 'package:hisab_kitab/features/billing/view/billing_view.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:hisab_kitab/features/dashboard/view/dashboard_view.dart';
import 'package:hisab_kitab/features/membership_request/view/request_view.dart';
import 'package:hisab_kitab/features/notifications/view/notifications_view.dart';
import 'package:hisab_kitab/features/orders/view/orders_view.dart';
import 'package:hisab_kitab/features/payments/view/payments_view.dart';
import 'package:hisab_kitab/features/product/bloc/product_bloc.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_bloc.dart';
import 'package:hisab_kitab/features/profile/view/organisation_view.dart';
import 'package:hisab_kitab/features/profile/view/profile_view.dart';
import 'package:hisab_kitab/features/reports/view/reports_view.dart';
import 'package:hisab_kitab/features/search/bloc/search_bloc.dart';
import 'package:hisab_kitab/features/search/view/search_view.dart';
import 'package:hisab_kitab/features/settings/view/settings_view.dart';
import 'package:hisab_kitab/features/splash/splash_screen.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_bloc.dart';
import 'package:hisab_kitab/features/workers/view/workers_view.dart';

class AppRoutes {
  final _rootNavigatorKey = GlobalKey<NavigatorState>();

  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String dashboard = '/dashboard';
  static const String search = '/search';
  static const String workers = '/workers';
  static const String orders = '/orders';
  static const String billing = '/billing';
  static const String billingCreate = '/billing/create';
  static const String payments = '/payments';
  static const String reports = '/reports';
  static const String profile = '/profile';
  static const String membershipRequests = '/notifications/requests';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String organization = '/organization';
}

final List<RouteBase> appRoutes = [
  // ── AUTH ROUTES ─────────────────────────────────────────
  GoRoute(
    path: AppRoutes.splash,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: SplashScreen(),
      transitionsBuilder: _fadeTransition,
    ),
  ),
  GoRoute(
    path: AppRoutes.login,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: RouteBinding<LoginBloc>(
        bloc: () => getIt<LoginBloc>(),
        child: LoginScreen(),
      ),
      transitionsBuilder: _fadeTransition,
    ),
  ),

  GoRoute(
    path: AppRoutes.signup,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: RouteBinding<LoginBloc>(
        bloc: () => getIt<LoginBloc>(),
        child: const SignupScreen(),
      ),
      transitionsBuilder: _fadeTransition,
    ),
  ),

  // ── AUTHENTICATED SHELL ──────────────────────────────────
  ShellRoute(
    navigatorKey: GlobalKey<NavigatorState>(),
    builder: (context, state, child) {
      // Sync active route to LayoutBloc so sidebar highlights correctly
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.read<LayoutBloc>().add(SetActiveRoute(state.uri.path));
        }
      });
      return AppShell(child: child);
    },
    routes: [
      GoRoute(
        path: AppRoutes.dashboard,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<DashboardBloc>(
            bloc: () => getIt<DashboardBloc>(),
            child: DashboardView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.search,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<SearchBloc>(
            bloc: () => getIt<SearchBloc>(),
            child: SearchView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.workers,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<WorkerBloc>(
            bloc: () => getIt<WorkerBloc>(),
            child: const WorkersView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.orders,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OrdersView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.billing,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const BillingListView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.billingCreate,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<BillingBloc>(
            bloc: () => getIt<BillingBloc>(),
            child: const BillingView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.payments,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const PaymentsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.reports,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ReportsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<ProfileBloc>(
            bloc: () => getIt<ProfileBloc>(),
            child: const ProfileView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.settings,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<ProductBloc>(
            bloc: () => getIt<ProductBloc>(),
            child: const SettingsView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const NotificationsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.membershipRequests,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const RequestView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.organization,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: RouteBinding<ProfileBloc>(
            bloc: () => getIt<ProfileBloc>(),
            child: OrganisationView(),
          ),
          transitionsBuilder: _fadeTransition,
        ),
      ),
    ],
  ),
];

// ── APP SHELL ────────────────────────────────────────────────

// ── TRANSITION ───────────────────────────────────────────────
Widget _fadeTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  return FadeTransition(
    opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
    child: child,
  );
}
