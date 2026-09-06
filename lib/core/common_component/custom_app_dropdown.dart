import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';

class DropDownResponse {
  final String? text;
  final int? value;
  final String? tag;
  final int? parentId;

  const DropDownResponse({
    this.text,
    this.value,
    this.tag,
    this.parentId,
  });

  factory DropDownResponse.fromJson(Map<String, dynamic> json) {
    return DropDownResponse(
      text: json['text'] as String?,
      value: json['value'] as int?,
      tag: json['tag'] as String?,
      parentId: json['parentId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'value': value,
      'tag': tag,
      'parentId': parentId,
    };
  }
  static List<DropDownResponse> fromdecodedJsonList(List<dynamic>jsonList){
    return jsonList.map((item){
      return DropDownResponse(
        value: item['value'],
        text: item['text'],
        parentId: item['parentId'],
        tag: item['gstCode']
      );
    }).toList();
  }
}

class AppSearchDropdown extends StatefulWidget {
  final String hintText;
  final List<DropDownResponse> items;
  final DropDownResponse? selectedItem;
  final bool isEnabled;
  final bool isValidator;
  final double? width;
  final double maxDropdownHeight;
  final ValueChanged<DropDownResponse?>? onChanged;

  const AppSearchDropdown({
    super.key,
    required this.hintText,
    required this.items,
    this.selectedItem,
    this.isEnabled = true,
    this.isValidator = false,
    this.width,
    this.maxDropdownHeight = 250,
    this.onChanged,
  });

  @override
  State<AppSearchDropdown> createState() => _AppSearchDropdownState();
}

class _AppSearchDropdownState extends State<AppSearchDropdown> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();

  OverlayEntry? _overlayEntry;
  List<DropDownResponse> _filteredItems = [];
  DropDownResponse? _selectedItem;

  // Flag to prevent overlay from closing when tapping an item
  bool _isSelectingItem = false;
  bool _isOpen = false;
  @override
  void initState() {
    super.initState();
    _selectedItem = widget.selectedItem;
    _controller.text = widget.selectedItem?.text ?? '';
    _filteredItems = List.from(widget.items);
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant AppSearchDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedItem != widget.selectedItem) {
      _selectedItem = widget.selectedItem;
      _controller.text = widget.selectedItem?.text ?? '';
    }

    if (oldWidget.items != widget.items) {
      _filteredItems = List.from(widget.items);
      _rebuildOverlay();
    }
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus) {
      _showOverlay();
    } else {
      // Don't close if user is in the middle of selecting an item
      if (!_isSelectingItem) {
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && !_isSelectingItem) {
            _removeOverlay();
          }
        });
      }
    }
  }

  void _filterItems(String value) {
    setState(() {
      _filteredItems = widget.items.where((item) {
        return (item.text ?? '').toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
    _rebuildOverlay();
  }

  void _rebuildOverlay() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _overlayEntry != null) {
        _overlayEntry!.markNeedsBuild();
      }
    });
  }

  void _selectItem(DropDownResponse item) {
    _isSelectingItem = true;

    setState(() {
      _selectedItem = item;
      _controller.text = item.text ?? '';
      // Reset filter so all items show next time
      _filteredItems = List.from(widget.items);
    });

    widget.onChanged?.call(item);
    _removeOverlay();
    _focusNode.unfocus();

    // Reset flag after a short delay
    Future.delayed(const Duration(milliseconds: 300), () {
      _isSelectingItem = false;
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedItem = null;
      _controller.clear();
      _filteredItems = List.from(widget.items);
    });
    widget.onChanged?.call(null);
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;
    _overlayEntry = _createOverlay();
    _isOpen = true;
    setState(() {});
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;

    _isOpen = false;
    if (mounted) {
      setState(() {});
    }
  }

  OverlayEntry _createOverlay() {
    return OverlayEntry(
      builder: (overlayContext) {
        final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
        if (renderBox == null || !renderBox.attached) return const SizedBox.shrink();

        final Size size = renderBox.size;
        final Offset offset = renderBox.localToGlobal(Offset.zero);
        final screenHeight = MediaQuery.of(context).size.height;
        final bottomInset = MediaQuery.of(context).viewInsets.bottom;

        final double spaceBelow = screenHeight - bottomInset - offset.dy - size.height - 8;
        final double spaceAbove = offset.dy - 8;
        final bool showAbove = spaceBelow < widget.maxDropdownHeight && spaceAbove > spaceBelow;

        final double availableSpace = showAbove ? spaceAbove : spaceBelow;

        // ✅ Calculate actual content height based on item count
        const double itemHeight = 40.0; // ListTile dense height
        const double emptyHeight = 44.0;
        final double contentHeight = _filteredItems.isEmpty
            ? emptyHeight
            : _filteredItems.length * itemHeight;

        // ✅ Use actual content height if it fits, otherwise cap at available space
        final double dropdownHeight = contentHeight.clamp(0, availableSpace.clamp(100, widget.maxDropdownHeight));

        return Positioned(
          width: size.width,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: showAbove ? Alignment.topLeft : Alignment.bottomLeft,
            followerAnchor: showAbove ? Alignment.bottomLeft : Alignment.topLeft,
            offset: Offset(0, showAbove ? -4 : 4),
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                // ✅ Use exact height instead of ConstrainedBox maxHeight
                height: dropdownHeight,
                child: _filteredItems.isEmpty
                    ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('No Data Found'),
                )
                    : ListView.builder(
                  padding: EdgeInsets.zero,
                  // ✅ Remove shrinkWrap — fixed height SizedBox handles it
                  itemCount: _filteredItems.length,
                  itemBuilder: (_, index) {
                    final item = _filteredItems[index];
                    return InkWell( onTap: () => _selectItem(item),
                      child: ListTile(
                        dense: true,
                        title: Text(item.text ?? ''),
                        // onTap: () => _selectItem(item),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  // OverlayEntry _createOverlay() {
  //   return OverlayEntry(
  //     builder: (overlayContext) {
  //       final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
  //       if (renderBox == null || !renderBox.attached) return const SizedBox.shrink();
  //
  //       final Size size = renderBox.size;
  //       final Offset offset = renderBox.localToGlobal(Offset.zero);
  //       final screenHeight = MediaQuery.of(context).size.height;
  //       final bottomInset = MediaQuery.of(context).viewInsets.bottom;
  //
  //       final double spaceBelow = screenHeight - bottomInset - offset.dy - size.height - 8;
  //       final double spaceAbove = offset.dy - 8;
  //       final bool showAbove = spaceBelow < 150 && spaceAbove > spaceBelow;
  //
  //       // FIX 1: dense ListTile is 48px, not 40px
  //       const double itemHeight = 48.0;
  //       const double emptyHeight = 44.0;
  //
  //       final double contentHeight = _filteredItems.isEmpty
  //           ? emptyHeight
  //           : _filteredItems.length * itemHeight;
  //
  //       // FIX 2: use actual available space, cap at maxDropdownHeight — no double-clamp
  //       final double availableSpace = showAbove ? spaceAbove : spaceBelow;
  //       final double dropdownHeight = contentHeight.clamp(
  //         0,
  //         availableSpace.clamp(0, widget.maxDropdownHeight),
  //       );
  //
  //       return Positioned(
  //         width: size.width,
  //         child: CompositedTransformFollower(
  //           link: _layerLink,
  //           showWhenUnlinked: false,
  //           targetAnchor: showAbove ? Alignment.topLeft : Alignment.bottomLeft,
  //           followerAnchor: showAbove ? Alignment.bottomLeft : Alignment.topLeft,
  //           offset: Offset(0, showAbove ? -4 : 4),
  //           child: Material(
  //             elevation: 6,
  //             borderRadius: BorderRadius.circular(8),
  //             child: SizedBox(
  //               height: dropdownHeight,
  //               child: _filteredItems.isEmpty
  //                   ? const Padding(
  //                 padding: EdgeInsets.all(12),
  //                 child: Text('No Data Found'),
  //               )
  //                   : ListView.builder(
  //                 padding: EdgeInsets.zero,
  //                 itemCount: _filteredItems.length,
  //                 itemBuilder: (_, index) {
  //                   final item = _filteredItems[index];
  //                   return ListTile(
  //                     dense: true,
  //                     title: Text(item.text ?? ''),
  //                     onTap: () => _selectItem(item),
  //                   );
  //                 },
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
  @override
  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _controller.dispose();
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;
    final screenWidth = MediaQuery.of(context).size.width;
    double adjustedWidth = widget.width ?? screenWidth;
    if (widget.width == null) {
      if (screenWidth >= 600 && screenWidth < 1024) {
        adjustedWidth = screenWidth * 0.75;
      } else if (screenWidth >= 1024) {
        adjustedWidth = 350;
      }
    }

    return SizedBox(
      width: adjustedWidth,
      child: CompositedTransformTarget(
        link: _layerLink,
        child: TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          enabled: widget.isEnabled,
          validator: widget.isValidator
              ? (value) {
            if (_selectedItem == null) return widget.hintText;
            return null;
          }
              : null,
          decoration: InputDecoration(
            fillColor: widget.isEnabled? colors.cardSurface:colors.hoverSurface,
            hintText: widget.hintText,
            hintStyle: theme.textTheme.titleSmall?.copyWith(color: colors.textMuted),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:  BorderSide(
                color: colors.border,
                width: 1
              ),
            ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1.5,
                ),
                ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1.5,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            suffixIcon: _selectedItem != null
                ? IconButton(
              icon: const Icon(Icons.clear),
              onPressed: _clearSelection,
            )
                : Icon(
              _isOpen
                  ? Icons.arrow_drop_up_outlined
                  : Icons.arrow_drop_down_outlined,
            ),
          ),
          onChanged: _filterItems,
        ),
      ),
    );
  }
}
