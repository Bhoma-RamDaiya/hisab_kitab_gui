import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_bloc.dart';
import 'package:hisab_kitab/features/auth/login/view/login.dart';
import 'package:hisab_kitab/features/auth/login/view/sign_up_screens.dart';
import 'package:hisab_kitab/features/dashboard/view/dashboard_view.dart';
import 'package:hisab_kitab/features/search/view/search_view.dart';
import 'package:hisab_kitab/features/workers/view/workers_view.dart';
import 'package:hisab_kitab/features/orders/view/orders_view.dart';
import 'package:hisab_kitab/features/billing/view/billing_list_view.dart';
import 'package:hisab_kitab/features/billing/view/billing_view.dart';
import 'package:hisab_kitab/features/payments/view/payments_view.dart';
import 'package:hisab_kitab/features/reports/view/reports_view.dart';
import 'package:hisab_kitab/features/profile/view/profile_view.dart';
import 'package:hisab_kitab/features/settings/view/settings_view.dart';
import 'package:hisab_kitab/features/notifications/view/notifications_view.dart';
import 'package:hisab_kitab/features/splash/splash_screen.dart';
import 'package:hisab_kitab/core/layout/app_scaffold.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';

class AppRoutes {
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
  static const String settings = '/settings';
  static const String notifications = '/notifications';
}

final List<RouteBase> appRoutes = [
  // ── SPLASH ────────────────────────────────────────────────
  GoRoute(
    path: AppRoutes.splash,
    builder: (context, state) => const SplashScreen(),
  ),

  // ── LOGIN ─────────────────────────────────────────────────
  GoRoute(
    path: AppRoutes.login,
    name: 'login',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: BlocProvider(create: (_) => LoginBloc(), child: LoginScreen()),
      transitionsBuilder: _fadeTransition,
    ),
  ),

  // ── SIGNUP ────────────────────────────────────────────────
  GoRoute(
    path: AppRoutes.signup,
    name: 'signup',
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: BlocProvider(create: (_) => LoginBloc(), child: const SignupScreen()),
      transitionsBuilder: _fadeTransition,
    ),
  ),

  // ── AUTHENTICATED SYSTEM SHELL ─────────────────────────────
  ShellRoute(
    navigatorKey: GlobalKey<NavigatorState>(),
    builder: (context, state, child) {
      final activePath = state.uri.path;

      final menuItems = [
        const AppSidebarItemModel(
          title: 'Dashboard',
          icon: Icons.dashboard_rounded,
          routePath: AppRoutes.dashboard,
        ),
        const AppSidebarItemModel(
          title: 'Search',
          icon: Icons.search_rounded,
          routePath: AppRoutes.search,
        ),
        const AppSidebarItemModel(
          title: 'Workers',
          icon: Icons.people_rounded,
          routePath: AppRoutes.workers,
        ),
        const AppSidebarItemModel(
          title: 'Orders',
          icon: Icons.assignment_rounded,
          routePath: AppRoutes.orders,
        ),
        const AppSidebarItemModel(
          title: 'Billing',
          icon: Icons.receipt_long_rounded,
          routePath: AppRoutes.billing,
        ),
        const AppSidebarItemModel(
          title: 'Payments',
          icon: Icons.account_balance_wallet_rounded,
          routePath: AppRoutes.payments,
        ),
        const AppSidebarItemModel(
          title: 'Reports',
          icon: Icons.analytics_rounded,
          routePath: AppRoutes.reports,
        ),
        const AppSidebarItemModel(
          title: 'Profile',
          icon: Icons.person_rounded,
          routePath: AppRoutes.profile,
        ),
        const AppSidebarItemModel(
          title: 'Settings',
          icon: Icons.settings_rounded,
          routePath: AppRoutes.settings,
        ),
        const AppSidebarItemModel(
          title: 'Notifications',
          icon: Icons.notifications_rounded,
          routePath: AppRoutes.notifications,
        ),
      ];

      return AppScaffold(
        title: 'WorkFlow Pro',
        activePath: activePath,
        menuItems: menuItems,
        child: child,
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.dashboard,
        name: 'dashboard',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const DashboardView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.search,
        name: 'search',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SearchView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.workers,
        name: 'workers',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const WorkersView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.orders,
        name: 'orders',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OrdersView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.billing,
        name: 'billing',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const BillingListView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.billingCreate,
        name: 'billingCreate',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const BillingView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.payments,
        name: 'payments',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const PaymentsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.reports,
        name: 'reports',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ReportsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const ProfileView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SettingsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        name: 'notifications',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const NotificationsView(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
    ],
  ),
];

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  debugLogDiagnostics: true,
  routes: appRoutes,
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '404',
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2563EB),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Page not found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => context.go(AppRoutes.login),
            child: const Text('Back to Login'),
          ),
        ],
      ),
    ),
  ),
);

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

