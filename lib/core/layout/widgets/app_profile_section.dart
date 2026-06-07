import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

class AppProfileSection extends StatelessWidget {
  final bool isHeader;
  const AppProfileSection({super.key , this.isHeader = false });

  @override
  Widget build(BuildContext context) {
    final themeColors = context.appColors;

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        String name = 'Guest User';
        String role = 'Viewer';
        
        if (authState is AuthAuthenticated) {
          name = authState.session.userName.isNotEmpty ? authState.session.userName : 'Active User';
          role = authState.session.userRole.isNotEmpty ? authState.session.userRole : 'Admin';
        }

        // Get initials for avatar
        final initials = name.isNotEmpty
            ? name.trim().split(' ').map((l) => l.isNotEmpty ? l[0] : '').take(2).join().toUpperCase()
            : 'U';

        return BlocBuilder<LayoutBloc, LayoutState>(
          builder: (context, layoutState) {
            final isCollapsed = layoutState.isSidebarCollapsed;

            if (isCollapsed || isHeader) {
              return Tooltip(
                message: '$name ($role)',
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }

            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: themeColors.hoverSurface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: themeColors.subtleBorder,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.body.copyWith(
                            fontWeight: FontWeight.w600,
                            color: themeColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: themeColors.activeSurface,
                            borderRadius: BorderRadius.circular(AppRadius.xs),
                          ),
                          child: Text(
                            role.toUpperCase(),
                            style: AppTextStyles.badge.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
