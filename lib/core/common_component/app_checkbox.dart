import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final bool enabled;
  final String? label;

  const AppCheckbox({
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

    final checkbox = Checkbox(
      value: value,
      onChanged: effectiveOnChanged,
      activeColor: AppColors.primary,
      checkColor: Colors.white,
      side: BorderSide(
        color: enabled
            ? (isDark ? Colors.white54 : AppColors.border)
            : (isDark ? Colors.white24 : Colors.grey.shade400),
        width: 1.5,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    );

    if (label == null) {
      return checkbox;
    }

    return InkWell(
      onTap: enabled && onChanged != null ? () => onChanged!(!value) : null,
      borderRadius: BorderRadius.circular(6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          checkbox,
          const SizedBox(width: AppSpacing.xs),
          Text(
            label!,
            style: AppTextStyles.body.copyWith(
              color: enabled
                  ? (isDark ? Colors.white : AppColors.textPrimary)
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
