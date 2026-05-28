import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/theme/theme_bloc.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

class AppThemeSwitch extends StatelessWidget {
  const AppThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, layoutState) {
        final isCollapsed = layoutState.isSidebarCollapsed;

        return BlocBuilder<ThemeBloc, ThemeMode>(
          builder: (context, themeMode) {
            final isDark = themeMode == ThemeMode.dark;

            if (isCollapsed) {
              return Tooltip(
                message: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                child: InkWell(
                  onTap: () => context.read<ThemeBloc>().add(ToggleThemeEvent()),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha:0.05) : Colors.black.withValues(alpha:0.05),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: isDark ? AppColors.warning : AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),
              );
            }

            return Container(
              margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha:0.04) : Colors.black.withValues(alpha:0.03),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: isDark ? Colors.white.withValues(alpha:0.05) : Colors.black.withValues(alpha:0.05),
                ),
              ),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                leading: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: isDark ? AppColors.warning : AppColors.primary,
                  size: 20,
                ),
                title: Text(
                  isDark ? 'Dark Mode' : 'Light Mode',
                  style: AppTextStyles.navItem.copyWith(
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white70 : AppColors.textPrimary,
                  ),
                ),
                trailing: Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: isDark,
                    activeColor: AppColors.warning,
                    activeTrackColor: AppColors.warning.withValues(alpha:0.3),
                    inactiveThumbColor: AppColors.primary,
                    inactiveTrackColor: AppColors.border,
                    onChanged: (_) => context.read<ThemeBloc>().add(ToggleThemeEvent()),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
