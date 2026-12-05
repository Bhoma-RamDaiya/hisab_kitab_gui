import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

class AppSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool enabled;
  final String? label;

  const AppSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveOnChanged = enabled ? onChanged : null;

    final switchWidget = Switch(
      value: value,
      onChanged: effectiveOnChanged,
      activeThumbColor: Colors.white,
      activeTrackColor: AppColors.primary,
      inactiveThumbColor: isDark ? Colors.white70 : Colors.grey.shade600,
      inactiveTrackColor: isDark ? Colors.white12 : Colors.grey.shade300,
    );

    if (label == null) {
      return switchWidget;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label!,
            style: AppTextStyles.body.copyWith(
              color: enabled
                  ? (isDark ? Colors.white : AppColors.textPrimary)
                  : Colors.grey,
            ),
          ),
        ),
        switchWidget,
      ],
    );
  }
}
