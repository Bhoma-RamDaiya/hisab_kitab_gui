import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

/// Column definition for [CommonDataTable].
class TableColumnConfig<T> {
  final String title;
  final int flex;
  final double? width;
  final double? minWidth;
  final Widget Function(BuildContext context, T item) cellBuilder;

  const TableColumnConfig({
    required this.title,
    this.flex = 1,
    this.width,
    this.minWidth,
    required this.cellBuilder,
  });
}

/// Reusable responsive table built with ListView + Row.
/// Rows automatically grow in height when cell content wraps on small screens.
class CommonDataTable<T> extends StatelessWidget {
  final List<T> items;
  final List<TableColumnConfig<T>> columns;
  final bool isLoading;
  final String emptyMessage;
  final void Function(T item)? onRowTap;
  final bool showBorder;

  const CommonDataTable({
    super.key,
    required this.items,
    required this.columns,
    this.isLoading = false,
    this.emptyMessage = 'No records found',
    this.onRowTap,
    this.showBorder = false,
  });

  Widget _wrapCell(TableColumnConfig<T> col, Widget child) {
    if (col.width != null) {
      return SizedBox(width: col.width, child: child);
    }
    return Expanded(flex: col.flex, child: child);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? Colors.white12 : AppColors.border;
    final totalMinWidth = columns.fold<double>(
      0,
      (sum, col) => sum + (col.width ?? col.minWidth ?? 0),
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = math.max(constraints.maxWidth, totalMinWidth);
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
          // Header Row
          Container(
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade50,
              border: Border(bottom: BorderSide(color: borderColor)),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(columns.length, (i) {
                  final col = columns[i];
                  final isLast = i == columns.length - 1;
                  return _wrapCell(
                    col,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: showBorder && !isLast
                          ? BoxDecoration(
                              border: Border(right: BorderSide(color: borderColor)),
                            )
                          : null,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        col.title.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: isDark ? Colors.white70 : Colors.grey.shade600,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

          // Body
          if (isLoading && items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(emptyMessage)),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: borderColor),
              itemBuilder: (context, index) {
                final item = items[index];
                final row = IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: List.generate(columns.length, (i) {
                      final col = columns[i];
                      final isLast = i == columns.length - 1;
                      return _wrapCell(
                        col,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: showBorder && !isLast
                              ? BoxDecoration(
                                  border: Border(right: BorderSide(color: borderColor)),
                                )
                              : null,
                          alignment: Alignment.centerLeft,
                          child: col.cellBuilder(context, item),
                        ),
                      );
                    }),
                  ),
                );

                if (onRowTap != null) {
                  return InkWell(
                    onTap: () => onRowTap!(item),
                    child: row,
                  );
                }
                return row;
              },
            ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

