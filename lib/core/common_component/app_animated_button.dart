import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

class AppAnimatedButton extends StatefulWidget {
  final VoidCallback onTap;
  final String text;
  final IconData? icon;
  final bool isPrimaryButton;
  final double? width;
  final double? height;
  final double borderRadius;
  final BorderSide? side;
  final bool isFullWidth;
  final EdgeInsets? padding;
  final double iconSize;

  const AppAnimatedButton({
    super.key,
    required this.onTap,
    required this.text,
    this.icon,
    this.width,
    this.height = 42,
    this.borderRadius = 8,
    this.side,
    this.isFullWidth = false,
    this.padding,
    this.isPrimaryButton = true,
    this.iconSize = 16,
  });

  @override
  State<AppAnimatedButton> createState() => _AppAnimatedButtonState();
}

class _AppAnimatedButtonState extends State<AppAnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;
  Color defaultBgColor =  AppColors.primary;
  Color defaultFgColor =  Colors.white;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColors = context.appColors;
    if(widget.isPrimaryButton){
 defaultBgColor = themeColors.primaryAction;
 defaultFgColor = themeColors.onPrimaryAction;
    } else {
      defaultBgColor = themeColors.mutedSurface;
      defaultFgColor = themeColors.textPrimary;
    }

    Widget buttonContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon( widget.icon , size: widget.iconSize,),
          const SizedBox(width: AppSpacing.sm),
        ],
        Text(widget.text),
      ],
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) {
          _controller.reverse();
          widget.onTap();
        },
        onTapCancel: () => _controller.reverse(),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: widget.isFullWidth ? double.infinity : widget.width,
            height: widget.height,
            padding: widget.padding ??
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _isHovered
                  ? defaultBgColor.withValues(alpha: 0.85)
                  : defaultBgColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                        color: defaultBgColor.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : null,
            ),
            child: Center(
              child: DefaultTextStyle.merge(
                style: TextStyle(
                  color: defaultFgColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  fontFamily: 'Inter',
                ),
                child: IconTheme.merge(
                  data: IconThemeData(
                    color: defaultFgColor,
                    size: 18,
                  ),
                  child: buttonContent,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
