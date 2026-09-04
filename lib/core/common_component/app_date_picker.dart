import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:intl/intl.dart';
class AppDatePickerHelper {
  static Future<DateTime?> pickDate(
      BuildContext context,
      ) async {
    return await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
  }
}

class AppDatePicker extends StatelessWidget {

  final VoidCallback onPressed;

  final String hintText;
  final String text;

  final double? width;

  final bool isValidator;
  final bool enabled;

  final String? validationMessage;

  const AppDatePicker({
    super.key,
    required this.onPressed,
    required this.text,

    this.hintText = '',
    this.width,

    this.isValidator = false,
    this.enabled = true,

    this.validationMessage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;
    return FormField<String>(

      validator: (_) {

        if (isValidator &&
            text.trim().isEmpty) {

          return validationMessage ??
              '$hintText is required';
        }

        return null;
      },

      builder: (state) {

        return SizedBox(
          width: width,

          child: InkWell(
            onTap: enabled
                ? onPressed
                : null,

            borderRadius:
            BorderRadius.circular(8),

            child: InputDecorator(
              isEmpty: text.isEmpty,
              // decoration: InputDecoration(
              //
              //   labelText: hintText,
              //
              //   floatingLabelBehavior:
              //   FloatingLabelBehavior.auto,
              //
              //   filled: true,
              //
              //   fillColor:
              //   AppColors.cardBg,
              //
              //   contentPadding:
              //   const EdgeInsets.symmetric(
              //     horizontal: 12,
              //     vertical: 14,
              //   ),
              //
              //   suffixIcon: const Icon(
              //     Icons.calendar_month,
              //   ),
              //
              //   border: OutlineInputBorder(
              //     borderRadius:
              //     BorderRadius.circular(8),
              //   ),
              //
              //   enabledBorder:
              //   OutlineInputBorder(
              //     borderRadius:
              //     BorderRadius.circular(8),
              //
              //     borderSide: BorderSide(
              //       color: AppColors.border,
              //     ),
              //   ),
              //
              //   focusedBorder:
              //   OutlineInputBorder(
              //     borderRadius:
              //     BorderRadius.circular(8),
              //
              //     borderSide: BorderSide(
              //       color: AppColors.primary,
              //       width: 1.5,
              //     ),
              //   ),
              //
              //   errorBorder:
              //   OutlineInputBorder(
              //     borderRadius:
              //     BorderRadius.circular(8),
              //
              //     borderSide: BorderSide(
              //       color: AppColors.error,
              //     ),
              //   ),
              //
              //   errorText: state.errorText,
              // ),
              decoration: InputDecoration(
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              fillColor: enabled
                  ? colors.cardSurface
                  : colors.hoverSurface,
              hintText: hintText,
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
        suffixIcon: const Icon(
            Icons.calendar_month,
          ),

            ),
              child: Text(
                text,

                style: text.isNotEmpty
                    ? theme.textTheme.bodyMedium
                    : theme.textTheme.bodySmall,
              ),
            ),
          ),
        );
      },
    );
  }
}

class AppDateFormatter {
  AppDateFormatter._();

  /// =========================
  /// DISPLAY FORMATS
  /// =========================

  /// 12-08-2025
  static String ddMMyyyy(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd-MM-yyyy').format(date);
  }

  /// 12/08/2025
  static String ddSlashMMyyyy(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// 12 Aug 2025
  static String ddMMMyyyy(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd MMM yyyy').format(date);
  }

  /// Monday, 12 Aug 2025
  static String fullDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('EEEE, dd MMM yyyy').format(date);
  }

  /// =========================
  /// DATE + TIME FORMATS
  /// =========================

  /// 12-08-2025 10:30 AM
  static String ddMMyyyyhhmma(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd-MM-yyyy hh:mm a').format(date);
  }

  /// 12/08/2025 22:30
  static String ddSlashMMyyyyHHmm(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  /// 2025-08-12 22:30:15
  static String yyyyMMddHHmmss(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
  }

  /// =========================
  /// API FORMATS
  /// =========================

  /// 2025-08-12
  static String apiDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// 2025-08-12T22:30:15
  static String apiDateTime(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyy-MM-ddTHH:mm:ss').format(date);
  }

  /// =========================
  /// TIME ONLY
  /// =========================

  /// 10:30 AM
  static String hhmma(DateTime? date) {
    if (date == null) return '';
    return DateFormat('hh:mm a').format(date);
  }

  /// 22:30
  static String HHmm(DateTime? date) {
    if (date == null) return '';
    return DateFormat('HH:mm').format(date);
  }

  /// =========================
  /// PARSE METHODS
  /// =========================

  static DateTime? parseApiDate(String? date) {
    if (date == null || date.isEmpty) return null;

    try {
      return DateFormat('yyyy-MM-dd').parse(date);
    } catch (_) {
      return null;
    }
  }

  static DateTime? parseDisplayDate(String? date) {
    if (date == null || date.isEmpty) return null;

    try {
      return DateFormat('dd-MM-yyyy').parse(date);
    } catch (_) {
      return null;
    }
  }
}