import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hisab_kitab/model/dropdownresponse.dart';
import 'package:hisab_kitab/theme/theme.dart';

import 'device_type.dart';

class LeftPanel extends StatelessWidget {
  final String quote;
  final String subtext;
  final List<StatItem> stats;

  const LeftPanel({
    required this.quote,
    required this.subtext,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppDecorations.sidebar,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                // Replace gradient with:
                image: DecorationImage(
                  image: AssetImage('assets/image/login_image.png'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Color(0xAA1F2D3D),
                    BlendMode.darken,
                  ),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFF253649), Color(0xFF1F2D3D)],
                ),
              ),
            ),
          ),

          // ── Decorative geometry ──────────────────────────────
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.06),
                  width: 40,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  width: 20,
                ),
              ),
            ),
          ),

          // ── Brand logo ───────────────────────────────────────
          const Positioned(
            top: 28,
            left: 32,
            child: Row(
              children: [
                CircleAvatar(radius: 4, backgroundColor: AppColors.primary),
                SizedBox(width: 8),
                Text(
                  'AdminOne',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            left: 32,
            right: 32,
            bottom: 44,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quote,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtext,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Color(0x99FFFFFF),
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: stats
                      .map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: StatPill(item: s),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatItem {
  final String number;
  final String label;
  const StatItem({required this.number, required this.label});
}

class StatPill extends StatelessWidget {
  final StatItem item;
  const StatPill({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.number,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              color: Color(0x80FFFFFF),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable text input field
class InputField extends StatelessWidget {
  final String? label;
  final String hint;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;

  const InputField({
    this.label,
    required this.hint,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label != null
            ? Text(label ?? '', style: AppTextStyles.sectionTitle)
            : const SizedBox.shrink(),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            labelText: hint,
            labelStyle: AppTextStyles.bodySmall,
            fillColor: AppColors.cardBg,
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, size: 18, color: AppColors.textMuted)
                : null,
            suffixIcon: suffixIcon,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}

/// Small colored badge / pill
class AppBadge extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const AppBadge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(label, style: AppTextStyles.badge.copyWith(color: textColor)),
    );
  }
}

/// Social login button (Google, GitHub, etc.)
class SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16, color: AppColors.textSecondary),
      label: Text(
        label,
        style: AppTextStyles.body.copyWith(color: AppColors.textPrimary),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10),
        side: const BorderSide(color: AppColors.border),
        backgroundColor: AppColors.cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }
}

class AppDropdown extends StatelessWidget {
  final List<DropDownResponse> items;
  final DropDownResponse? selectedItem;
  final String hintText;
  final Function(DropDownResponse?) onChanged;
  final bool isValidator;

  const AppDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.selectedItem,
    this.hintText = '',
    this.isValidator = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<DropDownResponse>(
      value: selectedItem,
      isExpanded: true,
      decoration: InputDecoration(
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.error),
        ),
        labelText: hintText,
        labelStyle: AppTextStyles.bodySmall,
        fillColor: AppColors.cardBg,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      ),

      items: items.map((item) {
        return DropdownMenuItem<DropDownResponse>(
          value: item,
          child: Text(item.text ?? ''),
        );
      }).toList(),

      onChanged: onChanged,

      validator: isValidator
          ? (value) {
              if (value == null) {
                return 'Please select $hintText';
              }
              return null;
            }
          : null,
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class AppTextFieldFormWidget extends StatefulWidget {
  final double? height;
  final double? width;
  final String hint;
  // final String? label;
  final String? validationMessage;
  final TextInputType keyboardType;
  final bool isEnabled;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final double? fontSize;
  final Color? textColor;
  final FontWeight? fontWeight;
  final String? Function(String?)? customValidator;
  final TextEditingController? controller;
  final String? initialValue;
  final int? maxLines;
  final int? minLines;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;
  final bool isValidator;
  final bool enabled;
  final Iterable<String>? autofillHints;
  final bool autoCorrect;
  final FocusNode? focusNode;
  final bool showPasswordType;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? backgroundColor;
  final VoidCallback? onTap;
  final bool isSearch;
  final AutovalidateMode? autovalidateMode;

  const AppTextFieldFormWidget({
    Key? key,
    this.height = 48,
    this.width = 350,
    this.hint = '',
    this.isEnabled = true,
    // this.label,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.fontSize = 14,
    this.fontWeight = FontWeight.normal,
    this.textColor,
    this.inputFormatters,
    this.customValidator,
    this.controller,
    this.initialValue,
    this.maxLines = 1,
    this.minLines,
    this.autofocus = false,
    this.textInputAction,
    this.isValidator = false,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.validationMessage,
    this.autofillHints,
    this.autoCorrect = false,
    this.focusNode,
    this.showPasswordType = false,
    this.suffixIcon,
    this.prefixIcon,
    this.backgroundColor,
    this.onTap,
    this.isSearch = false,
    this.autovalidateMode,
  }) : super(key: key);

  @override
  State<AppTextFieldFormWidget> createState() => _AppTextFieldFormWidgetState();
}

class _AppTextFieldFormWidgetState extends State<AppTextFieldFormWidget> {
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.showPasswordType;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;
    return LayoutBuilder(
      builder: (context, constraints)  {
        final resolvedWidth = widget.width == null
            ? double.infinity
            : widget.width! > constraints.maxWidth
            ? constraints.maxWidth
            : widget.width!;
        return SizedBox(
          height:
              (widget.maxLines! > 1 ||
                  widget.isValidator ||
                  widget.customValidator != null)
              ? null
              : widget.height,
          width: resolvedWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Label
              /// Text Field
              TextFormField(
                controller: widget.controller,
                initialValue: widget.controller == null
                    ? widget.initialValue
                    : null,
                focusNode: widget.focusNode,
                keyboardType: widget.keyboardType,
                obscureText: _obscureText,
                maxLength: widget.maxLength,
                maxLines: widget.maxLines,
                minLines: widget.minLines,
                autofocus: widget.autofocus,
                enabled: widget.enabled,
                autocorrect: widget.autoCorrect,
                textInputAction: widget.textInputAction,
                autofillHints: widget.autofillHints,
                inputFormatters: widget.inputFormatters,
                autovalidateMode: widget.autovalidateMode,
                onTap: widget.onTap,
                onChanged: widget.onChanged,
                onFieldSubmitted: widget.onSubmitted,
                onEditingComplete: widget.onEditingComplete,

                style: theme.textTheme.bodyMedium,
                validator: (value) {
                  if (widget.customValidator != null) {
                    return widget.customValidator!(value);
                  }

                  if (widget.isValidator) {
                    if (value == null || value.trim().isEmpty) {
                      return widget.validationMessage ??
                          "${widget.hint} is required";
                    }
                  }
                  return null;
                },

                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  fillColor: widget.isEnabled
                      ? colors.cardSurface
                      : colors.hoverSurface,
                  hintText: widget.hint,
                  hintStyle: theme.textTheme.titleSmall?.copyWith(
                    color: colors.textMuted,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: colors.border, width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.primary, width: 1.5),
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  prefixIcon: widget.isSearch
                      ? const Icon(Icons.search)
                      : widget.prefixIcon,

                  suffixIcon: widget.showPasswordType
                      ? IconButton(
                          icon: Icon(
                            _obscureText ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                        )
                      : widget.suffixIcon,
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}

class AppDropdownCustom<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedItem;

  /// UI
  final String hintText;
  final String? label;
  final double? width;
  final double? height;
  final Color? backgroundColor;

  /// Value handling
  final String Function(T) itemLabel;
  final dynamic Function(T)? itemValue;

  /// Actions
  final Function(T?) onChanged;

  /// Validation
  final bool isValidator;
  final String? validationMessage;
  final String? Function(T?)? customValidator;
  final AutovalidateMode? autovalidateMode;

  /// Behavior
  final bool enabled;
  final bool isExpanded;

  /// Icons
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  /// Styling
  final TextStyle? textStyle;
  final TextStyle? hintStyle;

  const AppDropdownCustom({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.onChanged,

    this.selectedItem,
    this.itemValue,

    this.hintText = '',
    this.label,
    this.width,
    this.height,
    this.backgroundColor,

    this.isValidator = false,
    this.validationMessage,
    this.customValidator,
    this.autovalidateMode,

    this.enabled = true,
    this.isExpanded = true,

    this.prefixIcon,
    this.suffixIcon,

    this.textStyle,
    this.hintStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Label
          if (label != null) ...[
            Text(label!, style: AppTextStyles.sectionTitle),
            const SizedBox(height: 5),
          ],

          /// Dropdown
          DropdownButtonFormField<T>(
            value: selectedItem,
            isExpanded: isExpanded,
            autovalidateMode: autovalidateMode,
            onChanged: enabled ? onChanged : null,

            style: textStyle ?? AppTextStyles.body,

            decoration: InputDecoration(
              labelText: hintText,
              labelStyle: hintStyle ?? AppTextStyles.bodySmall,

              filled: true,
              fillColor: backgroundColor ?? AppColors.cardBg,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),

              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.border),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.primary),
              ),

              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColors.error),
              ),
            ),

            items: items.map((item) {
              return DropdownMenuItem<T>(
                value: item,
                child: Text(itemLabel(item)),
              );
            }).toList(),

            validator: (value) {
              if (customValidator != null) {
                return customValidator!(value);
              }

              if (isValidator && value == null) {
                return validationMessage ?? "Please select $hintText";
              }

              return null;
            },
          ),
        ],
      ),
    );
  }
}

class LabelCustomWidget extends StatelessWidget {
  final bool isMobileView;
  final String label;
  final Widget widget;

  const LabelCustomWidget({
    super.key,
    required this.isMobileView,
    required this.label,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    if (isMobileView) {
      // Mobile: stack label above field, field takes full width
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label :', style: context.theme.textTheme.titleLarge),
          AppSpacing.sm.height,
          widget,
        ],
      );
    }

    // Desktop: label on the left, field on the right.
    // Expanded on the widget prevents overflow - the field takes
    // whatever space remains after the label, never demands a
    // fixed width from the Row's parent.
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('$label :', style: context.theme.textTheme.titleMedium),
        AppSpacing.md.width,
        Expanded(child: widget),
      ],
    );
  }
}
class SectionHeader extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String description;

  const SectionHeader({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        AppSpacing.md.width,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              AppSpacing.xs.height,
              Text(
                description,
                style: context.theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class ResponsiveFieldGrid extends StatelessWidget {
  final List<Widget> children;
  final int desktopColumns;
  final double spacing;

  const ResponsiveFieldGrid({
    super.key,
    required this.children,
    this.desktopColumns = 2,
    this.spacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = DeviceType.isMobile(context);
        final columns = isMobile ? 1 : desktopColumns;
        final totalSpacing = spacing * (columns - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: children
              .map((child) => SizedBox(width: itemWidth, child: child))
              .toList(),
        );
      },
    );
  }
}
