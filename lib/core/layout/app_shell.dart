import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';

import 'bloc/app_drawer_bloc.dart';

class AppShell extends StatefulWidget {
  final Widget child;
  const AppShell({required this.child});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final isDesktop = DeviceType.isDesktop(context);

    return MultiBlocListener(
      listeners: [
        BlocListener<LayoutBloc, LayoutState>(
          listenWhen: (p, c) => p.endDrawerTriggerCount != c.endDrawerTriggerCount,
          listener: (context, state) {
            if (state.endDrawerContent != null) {
              _scaffoldKey.currentState?.openEndDrawer();
            }
          },
        ),
        // Previously the drawer was initialized once at app boot with
        // hardcoded empty userRole/userName and never updated again,
        // so the sidebar never reflected the real logged-in user.
        // This listener re-initializes the drawer whenever AuthBloc
        // resolves an authenticated session.
        BlocListener<AuthBloc, AuthState>(
          listenWhen: (p, c) => c is AuthAuthenticated,
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              context.read<AppDrawerBloc>().add(
                InitializeDrawer(
                  userRole: state.session.userRole,
                  userName: state.session.userName,
                ),
              );
            }
          },
        ),
      ],
      child: isDesktop ? _buildDesktop(context) : _buildMobile(context),
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return  SafeArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<AppDrawerBloc, AppDrawerState>(
            builder: (context, drawerState) {
              return AppSidebar(menuItems: drawerState.menuItems);
            },
          ),
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    // return  SafeArea(child: widget.child);
    return Scaffold(
      // key: _scaffoldKey,
      // appBar: AppBar( leading: IconButton(onPressed: (){
      //   _scaffoldKey.currentState?.openDrawer();
      // }, icon: Icon(Icons.menu)),),
      drawer:  BlocBuilder<AppDrawerBloc, AppDrawerState>(
        builder: (context, drawerState) {
          return AppSidebar(menuItems: drawerState.menuItems);
        },
      ),
      body:
      widget.child,
    );
  }
}