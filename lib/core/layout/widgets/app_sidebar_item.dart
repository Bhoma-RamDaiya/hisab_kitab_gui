import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';

class AppSidebarItem extends StatefulWidget {
  final AppSidebarItemModel item;
  final bool isActive;
  final bool isCollapsed;
  final VoidCallback onTap;
  final AnimationController animationController;

  const AppSidebarItem({
    super.key,
    required this.item,
    required this.isActive,
    required this.isCollapsed,
    required this.onTap,
    required this.animationController,
  });

  @override
  State<AppSidebarItem> createState() => _AppSidebarItemState();
}

class _AppSidebarItemState extends State<AppSidebarItem> {
  late Animation<double> _fadeAnimation;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    // Size transition animation: controller=0(expanded) → text visible
    //                 controller=1(collapsed) → text invisible
    // So we REVERSE it: 0=invisible, 1=visible → use (1 - controller)
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: widget.animationController,
        curve: Curves.easeIn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = context.appColors;
    final activeColor = themeColors.primaryAction;
    final activeBg = themeColors.activeSurface;
    final hoverColor = themeColors.hoverSurface;
    final contentColor = widget.isActive ? activeColor : themeColors.textSecondary;
    return Tooltip(
      message: widget.isCollapsed ? widget.item.title : '',
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        cursor: SystemMouseCursors.click,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(AppRadius.md),
            hoverColor: hoverColor,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: widget.isActive
                    ? activeBg
                    : _hovered
                    ? hoverColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: widget.isActive
                      ? activeColor.withValues(alpha: 0.2)
                      : Colors.transparent,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: widget.isCollapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  Icon(widget.item.icon, color: contentColor, size: 20),
                  // Flexible makes the faded content YIELD space during animation
                  // exactly like SidebarXCell uses Flexible(flex:6) on its text
                  Flexible(
                    child: SizeTransition(
                      sizeFactor:ReverseAnimation(widget.animationController),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(width: 13),
                          Flexible(
                            child: Text(
                              widget.item.title,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
                                fontWeight: widget.isActive
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: contentColor,
                              ),
                            ),
                          ),
                          if (widget.item.badge != null) ...[
                            const SizedBox(width: 8),
                            widget.item.badge!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}