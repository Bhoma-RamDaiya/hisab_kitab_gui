import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';

class AppSidebarItem extends StatelessWidget {
  final AppSidebarItemModel item;
  final bool isActive;
  final bool isCollapsed;
  final VoidCallback onTap;

  const AppSidebarItem({
    super.key,
    required this.item,
    required this.isActive,
    required this.isCollapsed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final activeColor = AppColors.primary;
    final activeBg = isDark
        ? AppColors.primary.withValues(alpha:0.15)
        : AppColors.primaryLight;

    final hoverColor = isDark
        ? Colors.white.withValues(alpha:0.04)
        : Colors.black.withValues(alpha:0.02);

    final contentColor = isActive
        ? activeColor
        : (isDark ? Colors.white70 : AppColors.textSecondary);

    if (isCollapsed) {
      return Tooltip(
        message: item.title,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isActive ? activeBg : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(
                      color: isActive ? activeColor.withValues(alpha:0.3) : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    color: contentColor,
                    size: 22,
                  ),
                ),
                if (item.badge != null)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: item.badge!,
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          hoverColor: hoverColor,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isActive ? activeBg : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: isActive ? activeColor.withValues(alpha:0.2) : Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  color: contentColor,
                  size: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                      color: contentColor,
                    ),
                  ),
                ),
                if (item.badge != null) ...[
                  const SizedBox(width: 8),
                  item.badge!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
