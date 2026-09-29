import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_event.dart';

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
  void initState() {
    super.initState();
    // BlocListener only catches FUTURE transitions — if AuthBloc is
    // already AuthAuthenticated by the time this widget builds (auto
    // login on restart, hot reload during dev, etc.), the listener
    // below never fires because that transition already happened
    // before we started listening. This catches that "already there"
    // case once, on first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        context.read<AppDrawerBloc>().add(
          InitializeDrawer(
            userRole: authState.session.userRole,
            userName: authState.session.userName,
          ),
        );
        if (authState.session.hasOrganization) {
          context.read<OrganizationBloc>().add(const LoadOrganizationsEvent());
        }
      }
    });
  }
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
        // Still needed for genuine future transitions — e.g. logging
        // out and back in again while the app is already running.
        BlocListener<AuthBloc, AuthState>(
          listenWhen: (p, c) => c is AuthAuthenticated || c is AuthUnauthenticated,
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              context.read<AppDrawerBloc>().add(
                InitializeDrawer(
                  userRole: state.session.userRole,
                  userName: state.session.userName,
                ),
              );
              if (state.session.hasOrganization) {
                context.read<OrganizationBloc>().add(const LoadOrganizationsEvent());
              }
            } else if (state is AuthUnauthenticated) {
              context.read<OrganizationBloc>().add(const ClearOrganizationEvent());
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