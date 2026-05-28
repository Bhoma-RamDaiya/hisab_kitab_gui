import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

class AppAnimatedButton extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final double borderRadius;
  final BorderSide? side;
  final bool isFullWidth;
  final EdgeInsets? padding;

  const AppAnimatedButton({
    super.key,
    required this.onTap,
    required this.child,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height = 42,
    this.borderRadius = 8,
    this.side,
    this.isFullWidth = false,
    this.padding,
  });

  @override
  State<AppAnimatedButton> createState() => _AppAnimatedButtonState();
}

class _AppAnimatedButtonState extends State<AppAnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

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
    final defaultBgColor = widget.backgroundColor ?? AppColors.primary;
    final defaultFgColor = widget.foregroundColor ?? Colors.white;

    Widget buttonContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          widget.icon!,
          const SizedBox(width: AppSpacing.sm),
        ],
        widget.child,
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
              border: widget.side != null
                  ? Border.fromBorderSide(widget.side!)
                  : null,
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
