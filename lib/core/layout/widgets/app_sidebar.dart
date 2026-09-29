import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/common_component/side_bar_wrapper.dart';
import 'package:hisab_kitab/core/layout/widgets/app_logout_tile.dart';
import 'package:hisab_kitab/core/layout/widgets/app_profile_section.dart';
import 'package:hisab_kitab/core/layout/widgets/app_theme_switch.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar_item.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';
import 'package:hisab_kitab/features/organization/widget/organization_context_switcher.dart';

class AppSidebar extends StatelessWidget {
  final List<AppSidebarItemModel> menuItems;

  const AppSidebar({super.key, required this.menuItems});

  @override
  Widget build(BuildContext context) {
    final themeColors = context.appColors;

    return Material(
      child: BlocBuilder<LayoutBloc, LayoutState>(
        builder: (context, layoutState) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              String? userRole;
              bool hasOrganization = false;
              if (authState is AuthAuthenticated) {
                userRole = authState.session.userRole.toLowerCase();
                hasOrganization = authState.session.hasOrganization;
              }

              final filteredItems = menuItems.where((item) {
                if (item.permittedRoles == null || item.permittedRoles!.isEmpty) return true;
                if (userRole == null) return false;
                return item.permittedRoles!.map((r) => r.toLowerCase()).contains(userRole);
              }).toList();

              return SidebarAnimationWrapper(
                isCollapsed: layoutState.isSidebarCollapsed,
                builder: (context, visuallyCollapsed, currentWidth, animationController) {
                  return Container(
                    width: currentWidth,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      border: Border(
                        right: BorderSide(color: themeColors.border, width: 1),
                      ),
                    ),
                    child: ClipRect(
                      child: Column(
                        children: [
                          _buildHeader(context, visuallyCollapsed),

                          if (!visuallyCollapsed && hasOrganization)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: OrganizationContextSwitcher(),
                              ),
                            ),
                          const SizedBox(height: AppSpacing.md),
                          Expanded(
                            child: ListView.builder(
                              itemCount: filteredItems.length,
                              padding: EdgeInsets.zero,
                              itemBuilder: (context, index) {
                                final item = filteredItems[index];
                                if (item.routePath == AppRoutes.profile ||
                                    item.routePath == AppRoutes.settings ||
                                    item.routePath == AppRoutes.notifications) {
                                  return const SizedBox.shrink();
                                }
                                final isActive = layoutState.activeRoute == item.routePath;
                                return AppSidebarItem(
                                  item: item,
                                  isActive: isActive,
                                  isCollapsed: visuallyCollapsed,
                                  animationController: animationController, // ← passed down
                                  onTap: () {
                                    context.read<LayoutBloc>().add(SetActiveRoute(item.routePath));
                                    context.go(item.routePath);
                                  },
                                );
                              },
                            ),
                          ),
                          const Divider(height: 1),
                          if (!visuallyCollapsed) ...[
                            const SizedBox(height: AppSpacing.sm),
                            _buildBottomMenuItem(context, 'Profile', Icons.person_rounded, AppRoutes.profile, layoutState.activeRoute ?? '/'),
                            _buildBottomMenuItem(context, 'Settings', Icons.settings_rounded, AppRoutes.settings, layoutState.activeRoute ?? '/'),
                            _buildBottomMenuItem(context, 'Notifications', Icons.notifications_rounded, AppRoutes.notifications, layoutState.activeRoute ?? '/'),
                            const SizedBox(height: AppSpacing.sm),
                            const AppProfileSection(),
                            const SizedBox(height: AppSpacing.sm),
                            AppThemeSwitch(isCollapsed: visuallyCollapsed,),
                            const SizedBox(height: AppSpacing.xs),
                            const AppLogoutTile(),
                            const SizedBox(height: AppSpacing.sm),
                          ] else ...[
                            const SizedBox(height: AppSpacing.sm),
                            _buildBottomCollapsedItem(context, Icons.person_rounded, AppRoutes.profile, layoutState.activeRoute ?? '/'),
                            _buildBottomCollapsedItem(context, Icons.settings_rounded, AppRoutes.settings, layoutState.activeRoute ?? '/'),
                            _buildBottomCollapsedItem(context, Icons.notifications_rounded, AppRoutes.notifications, layoutState.activeRoute ?? '/'),
                            const SizedBox(height: AppSpacing.sm),
                            const AppProfileSection(),
                            const SizedBox(height: AppSpacing.sm),
                            AppThemeSwitch(isCollapsed: visuallyCollapsed,),
                            const SizedBox(height: AppSpacing.xs),
                            const AppLogoutTile(),
                            const SizedBox(height: AppSpacing.sm),
                          ],
                          if (!visuallyCollapsed)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                              child:    AppAnimatedButton(
                                onTap: () {
                                  context.read<LayoutBloc>().add(SetActiveRoute(AppRoutes.billingCreate));
                                  context.go(AppRoutes.billingCreate);
                                },
                                side: BorderSide(color: themeColors.border),
                                icon: Icons.person_add_rounded,
                                text: 'Create New',
                              ),
                            )
                          else
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: IconButton(
                                icon: const Icon(Icons.add_circle, color: Color(0xFF4F46E5), size: 36),
                                onPressed: () {
                                  context.read<LayoutBloc>().add(SetActiveRoute(AppRoutes.billingCreate));
                                  context.go(AppRoutes.billingCreate);
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBottomMenuItem(BuildContext context, String title, IconData icon, String route, String activeRoute) {
    final isActive = activeRoute == route;
    final themeColors = context.appColors;
    final contentColor = isActive ? themeColors.primaryAction : themeColors.textSecondary;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.read<LayoutBloc>().add(SetActiveRoute(route));
            context.go(route);
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? themeColors.activeSurface : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(icon, color: contentColor, size: 18),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                      color: contentColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomCollapsedItem(BuildContext context, IconData icon, String route, String activeRoute) {
    final isActive = activeRoute == route;
    final themeColors = context.appColors;
    return IconButton(
      icon: Icon(icon,
        color: isActive ? themeColors.primaryAction : themeColors.textSecondary,
        size: 20,
      ),
      onPressed: () {
        context.read<LayoutBloc>().add(SetActiveRoute(route));
        context.go(route);
      },
    );
  }

  Widget _buildHeader(BuildContext context, bool isCollapsed) {
    final themeColors = context.appColors;

    return Container(
      height: AppSpacing.appBarHeight,
      padding: EdgeInsets.only(
        left: isCollapsed ? 0 : AppSpacing.lg,
        right: isCollapsed ? 0 : AppSpacing.sm,
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
        children: [
          if (!isCollapsed) ...[
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Hisab Kitab',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Inter', fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: themeColors.textPrimary,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const Text('Admin',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Inter', fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36, height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF4F46E5),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child:  IconButton(
                icon: const Icon(Icons.menu , color: AppColors.cardBg, size: 22,),

                onPressed: () => context.read<LayoutBloc>().add(ToggleSidebar()),
              ),
            ),

          ] else ...[
            InkWell(
              onTap: () => context.read<LayoutBloc>().add(ToggleSidebar()),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF4F46E5),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: const Icon(Icons.menu, color: Colors.white, size: 22),
              ),
            ),
          ],
        ],
      ),
    );
  }
}