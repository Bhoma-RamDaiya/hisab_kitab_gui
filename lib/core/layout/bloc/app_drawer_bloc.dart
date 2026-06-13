import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';
import 'package:hisab_kitab/core/router/routes.dart';

// ── STATE ──────────────────────────────────────────────────
class AppDrawerState extends Equatable {
  final List<AppSidebarItemModel> menuItems;
  final String activeRoute;
  final String userRole;
  final String userName;

  const AppDrawerState({
    this.menuItems = const [],
    this.activeRoute = '',
    this.userRole = '',
    this.userName = '',
  });

  AppDrawerState copyWith({
    List<AppSidebarItemModel>? menuItems,
    String? activeRoute,
    String? userRole,
    String? userName,
  }) {
    return AppDrawerState(
      menuItems: menuItems ?? this.menuItems,
      activeRoute: activeRoute ?? this.activeRoute,
      userRole: userRole ?? this.userRole,
      userName: userName ?? this.userName,
    );
  }

  @override
  List<Object?> get props => [menuItems, activeRoute, userRole, userName];
}

// ── EVENTS ─────────────────────────────────────────────────
abstract class AppDrawerEvent extends Equatable {
  const AppDrawerEvent();
  @override
  List<Object?> get props => [];
}

class InitializeDrawer extends AppDrawerEvent {
  final String userRole;
  final String userName;
  const InitializeDrawer({required this.userRole, required this.userName});
  @override
  List<Object?> get props => [userRole, userName];
}

class UpdateActiveRoute extends AppDrawerEvent {
  final String route;
  const UpdateActiveRoute(this.route);
  @override
  List<Object?> get props => [route];
}

// ── BLOC ───────────────────────────────────────────────────
class AppDrawerBloc extends Bloc<AppDrawerEvent, AppDrawerState> {
  AppDrawerBloc() : super(const AppDrawerState()) {
    on<InitializeDrawer>(_onInitialize);
    on<UpdateActiveRoute>(_onUpdateActiveRoute);
  }

  void _onInitialize(InitializeDrawer event, Emitter<AppDrawerState> emit) {
    emit(state.copyWith(
      userRole: event.userRole,
      userName: event.userName,
      menuItems: _buildMenuForRole(event.userRole),
    ));
  }

  void _onUpdateActiveRoute(UpdateActiveRoute event, Emitter<AppDrawerState> emit) {
    emit(state.copyWith(activeRoute: event.route));
  }

  List<AppSidebarItemModel> _buildMenuForRole(String role) {
    final allItems = [
      const AppSidebarItemModel(
        title: 'Dashboard',
        icon: Icons.dashboard_rounded,
        routePath: AppRoutes.dashboard,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Search',
        icon: Icons.search_rounded,
        routePath: AppRoutes.search,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Workers',
        icon: Icons.people_rounded,
        routePath: AppRoutes.workers,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Orders',
        icon: Icons.assignment_rounded,
        routePath: AppRoutes.orders,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Billing',
        icon: Icons.receipt_long_rounded,
        routePath: AppRoutes.billing,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Payments',
        icon: Icons.account_balance_wallet_rounded,
        routePath: AppRoutes.payments,
        permittedRoles: [],
      ),
      const AppSidebarItemModel(
        title: 'Reports',
        icon: Icons.analytics_rounded,
        routePath: AppRoutes.reports,
        permittedRoles: [],
      ),
    ];

    // return allItems.where((item) {
    //   if (item.permittedRoles == null || item.permittedRoles!.isEmpty) return true;
    //   return item.permittedRoles!.contains(role.toLowerCase());
    // }).toList();
    return allItems;
  }
}