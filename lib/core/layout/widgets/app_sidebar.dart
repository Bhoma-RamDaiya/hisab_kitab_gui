import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar_item.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';

class AppSidebar extends StatelessWidget {
  final List<AppSidebarItemModel> menuItems;

  const AppSidebar({
    super.key,
    required this.menuItems,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, layoutState) {
        final isCollapsed = layoutState.isSidebarCollapsed;
        final sidebarWidth = isCollapsed ? 76.0 : 280.0;

        return BlocBuilder<AuthBloc, AuthState>(
          builder: (context, authState) {
            // Retrieve current user role for filtering
            String? userRole;
            if (authState is AuthAuthenticated) {
              userRole = authState.session.userRole.toLowerCase();
            }

            // Filter menu items by role
            final filteredItems = menuItems.where((item) {
              if (item.permittedRoles == null || item.permittedRoles!.isEmpty) {
                return true;
              }
              if (userRole == null) return false;
              return item.permittedRoles!
                  .map((r) => r.toLowerCase())
                  .contains(userRole);
            }).toList();

            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: sidebarWidth,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).canvasColor,
                border: Border(
                  right: BorderSide(
                    color: isDark ? Colors.white.withValues(alpha:0.08) : AppColors.border,
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                children: [
                  // --- Sidebar Header (Logo) ---
                  _buildHeader(context, isCollapsed, isDark),

                  const SizedBox(height: AppSpacing.md),

                  // --- Sidebar Navigation Menu Items ---
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredItems.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        // Don't show profile or settings in the main list scroll if we want them at bottom
                        if (item.routePath == AppRoutes.profile || item.routePath == AppRoutes.settings || item.routePath == AppRoutes.notifications) {
                          return const SizedBox.shrink();
                        }
                        final isActive = layoutState.activeRoute == item.routePath;

                        return AppSidebarItem(
                          item: item,
                          isActive: isActive,
                          isCollapsed: isCollapsed,
                          onTap: () {
                            context.read<LayoutBloc>().add(SetActiveRoute(item.routePath));
                            context.go(item.routePath);
                          },
                        );
                      },
                    ),
                  ),

                  const Divider(height: 1),

                  // --- Profile, Settings, Notifications at the bottom (Screen 5, 8, 9 style) ---
                  if (!isCollapsed) ...[
                    const SizedBox(height: AppSpacing.sm),
                    _buildBottomMenuItem(context, 'Profile', Icons.person_rounded, AppRoutes.profile, layoutState.activeRoute??'/'),
                    _buildBottomMenuItem(context, 'Settings', Icons.settings_rounded, AppRoutes.settings, layoutState.activeRoute??'/'),
                    _buildBottomMenuItem(context, 'Notifications', Icons.notifications_rounded, AppRoutes.notifications, layoutState.activeRoute??'/'),
                    const SizedBox(height: AppSpacing.sm),
                  ] else ...[
                    const SizedBox(height: AppSpacing.sm),
                    _buildBottomCollapsedItem(context, Icons.person_rounded, AppRoutes.profile, layoutState.activeRoute??'/'),
                    _buildBottomCollapsedItem(context, Icons.settings_rounded, AppRoutes.settings, layoutState.activeRoute??'/'),
                    _buildBottomCollapsedItem(context, Icons.notifications_rounded, AppRoutes.notifications, layoutState.activeRoute??'/'),
                    const SizedBox(height: AppSpacing.sm),
                  ],

                  // --- Sticky Create New Button ---
                  if (!isCollapsed) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      child: InkWell(
                        onTap: () {
                          // Navigate to Generate Invoice or Create Order
                          context.read<LayoutBloc>().add(SetActiveRoute(AppRoutes.billingCreate));
                          context.go(AppRoutes.billingCreate);
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4F46E5), // Indigo blue-purple gradient start
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF4F46E5).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              )
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Create New',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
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
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomMenuItem(BuildContext context, String title, IconData icon, String route, String activeRoute) {
    final isActive = activeRoute == route;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final contentColor = isActive
        ? AppColors.primary
        : (isDark ? Colors.white70 : AppColors.textSecondary);
    final activeBg = isDark
        ? AppColors.primary.withValues(alpha:0.15)
        : AppColors.primaryLight;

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
              color: isActive ? activeBg : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(icon, color: contentColor, size: 18),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: contentColor,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final contentColor = isActive ? AppColors.primary : (isDark ? Colors.white70 : AppColors.textSecondary);
    return IconButton(
      icon: Icon(icon, color: contentColor, size: 20),
      onPressed: () {
        context.read<LayoutBloc>().add(SetActiveRoute(route));
        context.go(route);
      },
    );
  }

  Widget _buildHeader(BuildContext context, bool isCollapsed, bool isDark) {
    return Container(
      height: AppSpacing.appBarHeight,
      padding: EdgeInsets.only(
        left: isCollapsed ? 0 : AppSpacing.lg,
        right: isCollapsed ? 0 : AppSpacing.sm,
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment:
            isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
        children: [
          if (!isCollapsed) ...[
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4F46E5),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(
                    Icons.bolt,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'WorkFlow Pro',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const Text(
                      'Industrial-Professional',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.chevron_left_rounded),
              onPressed: () => context.read<LayoutBloc>().add(ToggleSidebar()),
              tooltip: 'Collapse',
            ),
          ] else ...[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () => context.read<LayoutBloc>().add(ToggleSidebar()),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: const Icon(
                      Icons.bolt,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
