import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:trina_grid/trina_grid.dart';

/// Helper to build a [TrinaColumn] with common defaults (sorting, custom cell widget, etc.).
TrinaColumn buildTrinaColumn({
  required String title,
  required String field,
  TrinaColumnType? type,
  double width = TrinaGridSettings.columnWidth,
  bool enableSorting = true,
  bool enableEditingMode = false,
  bool enableContextMenu = false,
  bool enableDropToResize = false,
  TrinaColumnRenderer? renderer,
}) {
  return TrinaColumn(
    title: title,
    field: field,
    type: type ?? TrinaColumnType.text(),
    width: width,
    enableSorting: enableSorting,
    enableEditingMode: enableEditingMode,
    enableContextMenu: enableContextMenu,
    enableDropToResize: enableDropToResize,
    renderer: renderer,
  );
}

/// Reusable read-only TrinaGrid for displaying data, sorting, filtering, and custom cell widgets.
class CommonTrinaGrid extends StatefulWidget {
  final List<TrinaColumn> columns;
  final List<TrinaRow> rows;
  final TrinaOnLoadedEventCallback? onLoaded;
  final TrinaOnRowDoubleTapEventCallback? onRowDoubleTap;
  final bool showFilter;
  final double? height;
  final TrinaGridConfiguration? configuration;

  const CommonTrinaGrid({
    super.key,
    required this.columns,
    required this.rows,
    this.onLoaded,
    this.onRowDoubleTap,
    this.showFilter = false,
    this.height,
    this.configuration,
  });

  @override
  State<CommonTrinaGrid> createState() => _CommonTrinaGridState();
}

class _CommonTrinaGridState extends State<CommonTrinaGrid> {
  TrinaGridStateManager? _stateManager;
  late bool _isFilterVisible;

  @override
  void initState() {
    super.initState();
    _isFilterVisible = widget.showFilter;
  }

  @override
  void didUpdateWidget(covariant CommonTrinaGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rows != widget.rows && _stateManager != null) {
      _stateManager!.removeAllRows();
      _stateManager!.appendRows(widget.rows);
    }
  }

  void _toggleFilter() {
    setState(() {
      _isFilterVisible = !_isFilterVisible;
    });
    _stateManager?.setShowColumnFilter(_isFilterVisible);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final grid = TrinaGrid(
      columns: widget.columns,
      rows: widget.rows,
      mode: TrinaGridMode.readOnly,
      onLoaded: (event) {
        _stateManager = event.stateManager;
        if (_isFilterVisible) {
          event.stateManager.setShowColumnFilter(true);
        }
        widget.onLoaded?.call(event);
      },
      onRowDoubleTap: widget.onRowDoubleTap,
      configuration: widget.configuration ?? _defaultConfig(context),
    );

    return Container(
      height: widget.height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Stack(
        children: [
          grid,
          Positioned(
            top: 6,
            right: 6,
            child: Tooltip(
              message: _isFilterVisible ? 'Hide Filters' : 'Show Filters',
              child: InkWell(
                onTap: _toggleFilter,
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    _isFilterVisible
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable editable TrinaGrid for inline cell editing.
class EditableTrinaGrid extends StatelessWidget {
  final List<TrinaColumn> columns;
  final List<TrinaRow> rows;
  final TrinaOnChangedEventCallback? onChanged;
  final TrinaOnLoadedEventCallback? onLoaded;
  final bool showFilter;
  final double? height;
  final TrinaGridConfiguration? configuration;

  const EditableTrinaGrid({
    super.key,
    required this.columns,
    required this.rows,
    this.onChanged,
    this.onLoaded,
    this.showFilter = false,
    this.height,
    this.configuration,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final grid = TrinaGrid(
      key: ValueKey(rows.length),
      columns: columns,
      rows: rows,
      mode: TrinaGridMode.normal,
      onChanged: onChanged,
      onLoaded: (event) {
        if (showFilter) {
          event.stateManager.setShowColumnFilter(true);
        }
        onLoaded?.call(event);
      },
      configuration: configuration ?? _defaultConfig(context),
    );

    return Container(
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: grid,
    );
  }
}

TrinaGridConfiguration _defaultConfig(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF253649) : Colors.white;
  final borderColor = isDark ? Colors.white12 : AppColors.border;

  return TrinaGridConfiguration(
    columnSize: const TrinaGridColumnSizeConfig(
      autoSizeMode: TrinaAutoSizeMode.scale,
    ),
    style: isDark
        ? TrinaGridStyleConfig.dark(
            gridBackgroundColor: bgColor,
            rowColor: bgColor,
            borderColor: borderColor,
            gridBorderColor: Colors.transparent,
          )
        : TrinaGridStyleConfig(
            gridBackgroundColor: bgColor,
            rowColor: bgColor,
            borderColor: borderColor,
            gridBorderColor: Colors.transparent,
          ),
  );
}

