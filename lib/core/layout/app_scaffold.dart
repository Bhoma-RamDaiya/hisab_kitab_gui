import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar.dart';
import 'package:hisab_kitab/core/layout/widgets/app_navigation_drawer.dart';
import 'package:hisab_kitab/core/layout/widgets/app_end_drawer.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;
  final List<AppSidebarItemModel> menuItems;
  final String? title;
  final String activePath;

  const AppScaffold({
    super.key,
    required this.child,
    required this.menuItems,
    required this.activePath,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LayoutBloc(),
      child: _AppScaffoldContent(
        menuItems: menuItems,
        title: title,
        activePath: activePath,
        child: child,
      ),
    );
  }
}

class _AppScaffoldContent extends StatefulWidget {
  final Widget child;
  final List<AppSidebarItemModel> menuItems;
  final String? title;
  final String activePath;

  const _AppScaffoldContent({
    required this.child,
    required this.menuItems,
    required this.activePath,
    this.title,
  });

  @override
  State<_AppScaffoldContent> createState() => _AppScaffoldContentState();
}

class _AppScaffoldContentState extends State<_AppScaffoldContent> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<LayoutBloc>().add(SetActiveRoute(widget.activePath));
      }
    });
  }

  @override
  void didUpdateWidget(covariant _AppScaffoldContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activePath != widget.activePath) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<LayoutBloc>().add(SetActiveRoute(widget.activePath));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = DeviceType.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final appBar = isDesktop
        ? null
        : AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.menu_rounded),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
            title: Text(
              widget.title ?? 'HisabKitab',
              style: AppTextStyles.sectionTitle.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
            actions: [
              // Shows icon only if right-side contextual endDrawer contains content
              BlocBuilder<LayoutBloc, LayoutState>(
                builder: (context, state) {
                  if (state.endDrawerContent != null) {
                    return IconButton(
                      icon: const Icon(Icons.info_outline_rounded),
                      tooltip: 'View details',
                      onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(
                color: isDark ? Colors.white.withValues(alpha:0.08) : AppColors.border,
                height: 1.0,
              ),
            ),
          );

    return BlocListener<LayoutBloc, LayoutState>(
      listenWhen: (previous, current) =>
          previous.endDrawerTriggerCount != current.endDrawerTriggerCount,
      listener: (context, state) {
        if (state.endDrawerContent != null) {
          // Open the contextual drawer reactively upon state update
          _scaffoldKey.currentState?.openEndDrawer();
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: appBar,
        drawer: isDesktop
            ? null
            : AppNavigationDrawer(menuItems: widget.menuItems),
        endDrawer: const AppEndDrawer(),
        body: SafeArea(
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppSidebar(menuItems: widget.menuItems),
                    Expanded(
                      child: Container(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        child: widget.child,
                      ),
                    ),
                  ],
                )
              : Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: widget.child,
                ),
        ),
      ),
    );
  }
}
