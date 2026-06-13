import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/layout/bloc/app_drawer_bloc.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppDrawerBloc, AppDrawerState>(
      builder: (context, state) {
        return AppSidebar(
          menuItems: state.menuItems,
        );
      },
    );
  }
}