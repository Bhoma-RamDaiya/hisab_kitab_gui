import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

/// Reusable animated outline button that smoothly fills with its outline color
/// on hover or press.
class AppOutlinedButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? color;
  final bool isLoading;
  final double? width;
  final double? height;

  const AppOutlinedButton({
    super.key,
    required this.text,
    this.onTap,
    this.icon,
    this.color,
    this.isLoading = false,
    this.width,
    this.height,
  });

  @override
  State<AppOutlinedButton> createState() => _AppOutlinedButtonState();
}

class _AppOutlinedButtonState extends State<AppOutlinedButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.color ?? AppColors.primary;
    final isFilled = (_isHovered || _isPressed) && widget.onTap != null && !widget.isLoading;
    final fgColor = isFilled ? Colors.white : baseColor;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.isLoading ? null : widget.onTap,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              width: widget.width,
              height: widget.height,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isFilled ? baseColor : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(
                  color: widget.onTap == null ? Colors.grey.shade400 : baseColor,
                  width: 1.5,
                ),
              ),
              child: widget.isLoading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fgColor,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.icon != null) ...[
                          Icon(widget.icon, size: 18, color: fgColor),
                          const SizedBox(width: 8),
                        ],
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            color: widget.onTap == null ? Colors.grey : fgColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                          child: Text(widget.text),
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
