import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/theme/theme_bloc.dart';

class AppThemeSwitch extends StatelessWidget {
  final bool compact;
  final bool isCollapsed;

  const AppThemeSwitch({
    super.key,
    this.compact = false,
    this.isCollapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeMode>(
      builder: (context, themeMode) {
        final isDark = themeMode == ThemeMode.dark;
        final themeColors = context.appColors;

        if (isCollapsed || compact) {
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
                  color: themeColors.hoverSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: themeColors.primaryAction,
                  size: 20,
                ),
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: AppSpacing.xs),
          child: Material(
            color: themeColors.hoverSurface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: InkWell(
              onTap: () => context.read<ThemeBloc>().add(ToggleThemeEvent()),
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: themeColors.subtleBorder),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: themeColors.primaryAction,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        isDark ? 'Dark Mode' : 'Light Mode',
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.navItem.copyWith(
                          fontWeight: FontWeight.w500,
                          color: themeColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    SizedBox(
                      width: 38,
                      height: 22,
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: Switch(
                          value: isDark,
                          activeThumbColor: themeColors.primaryAction,
                          activeTrackColor: themeColors.activeSurface,
                          inactiveThumbColor: themeColors.primaryAction,
                          inactiveTrackColor: themeColors.border,
                          onChanged: (_) =>
                              context.read<ThemeBloc>().add(ToggleThemeEvent()),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}