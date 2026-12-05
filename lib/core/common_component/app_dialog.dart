import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

enum AppDialogType { error, success, warning, info }

/// Responsive dialog width presets.
/// - Mobile (< 600): full available width with horizontal padding.
/// - Tablet (600..1023): Medium (0.75) and Large (0.85); [small] falls back to [medium].
/// - Desktop/Web (>= 1024): Small (0.65), Medium (0.75), Large (0.85).
enum AppDialogSize { small, medium, large }

class AppDialog extends StatelessWidget {
  final String? title;
  final String? message;
  final AppDialogType type;
  final AppDialogSize size;
  final Widget? header;
  final Widget? content;
  final Widget? footer;
  final bool showHeader;
  final bool showFooter;
  final String confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const AppDialog({
    super.key,
    this.title,
    this.message,
    this.type = AppDialogType.info,
    this.size = AppDialogSize.medium,
    this.header,
    this.content,
    this.footer,
    this.showHeader = true,
    this.showFooter = true,
    this.confirmText = 'OK',
    this.cancelText,
    this.onConfirm,
    this.onCancel,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    String? message,
    AppDialogType type = AppDialogType.info,
    AppDialogSize size = AppDialogSize.medium,
    Widget? header,
    Widget? content,
    Widget? footer,
    bool showHeader = true,
    bool showFooter = true,
    String confirmText = 'OK',
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) => AppDialog(
        title: title,
        message: message,
        type: type,
        size: size,
        header: header,
        content: content,
        footer: footer,
        showHeader: showHeader,
        showFooter: showFooter,
        confirmText: confirmText,
        cancelText: cancelText,
        onConfirm: onConfirm,
        onCancel: onCancel,
      ),
    );
  }

  double _resolveMaxWidth(double screenWidth) {
    // Mobile: < 600 -> full available width
    if (screenWidth < 600) {
      return screenWidth;
    }
    // Tablet: 600..1023 -> only Medium and Large (Small maps to Medium)
    if (screenWidth < 1024) {
      switch (size) {
        case AppDialogSize.small:
        case AppDialogSize.medium:
          return screenWidth * 0.75;
        case AppDialogSize.large:
          return screenWidth * 0.85;
      }
    }
    // Desktop / Web: >= 1024 -> Small (0.65), Medium (0.75), Large (0.85)
    switch (size) {
      case AppDialogSize.small:
        return screenWidth * 0.65;
      case AppDialogSize.medium:
        return screenWidth * 0.75;
      case AppDialogSize.large:
        return screenWidth * 0.85;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final isMobile = screenWidth < 600;

    final maxDialogWidth = _resolveMaxWidth(screenWidth);
    final maxDialogHeight = screenHeight * 0.9;

    Color headerColor;
    IconData iconData;
    switch (type) {
      case AppDialogType.error:
        headerColor = AppColors.error;
        iconData = Icons.error_outline_rounded;
        break;
      case AppDialogType.success:
        headerColor = AppColors.success;
        iconData = Icons.check_circle_outline_rounded;
        break;
      case AppDialogType.warning:
        headerColor = AppColors.warning;
        iconData = Icons.warning_amber_rounded;
        break;
      case AppDialogType.info:
        headerColor = AppColors.info;
        iconData = Icons.info_outline_rounded;
        break;
    }

    return Dialog(
      backgroundColor: Theme.of(context).canvasColor,
      elevation: 8,
      insetPadding: isMobile
          ? const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.lg)
          : const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxDialogWidth,
          maxHeight: maxDialogHeight,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Fixed Header
            if (showHeader)
              header ??
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: headerColor.withValues(alpha: 0.1),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppRadius.md),
                        topRight: Radius.circular(AppRadius.md),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: headerColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(iconData, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        if (title != null)
                          Expanded(
                            child: Text(
                              title!,
                              style: AppTextStyles.sectionTitle.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.textPrimary,
                              ),
                            ),
                          ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            Navigator.pop(context);
                            onCancel?.call();
                          },
                        ),
                      ],
                    ),
                  ),

            // Scrollable Body (only scrolls when content exceeds maxHeight)
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: content ??
                    (message != null
                        ? Text(
                            message!,
                            style: AppTextStyles.body.copyWith(
                              fontSize: 14,
                              color: isDark ? Colors.white70 : AppColors.textSecondary,
                            ),
                          )
                        : const SizedBox.shrink()),
              ),
            ),

            // Fixed Footer
            if (showFooter)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: footer ??
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (cancelText != null) ...[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                onCancel?.call();
                              },
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                              child: Text(cancelText!),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                        ],
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              onConfirm?.call();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: headerColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: Text(confirmText),
                          ),
                        ),
                      ],
                    ),
              ),
          ],
        ),
      ),
    );
  }
}
