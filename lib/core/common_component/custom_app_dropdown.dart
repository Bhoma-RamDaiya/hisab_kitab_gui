import 'package:flutter/material.dart';

// Your existing data model class
class DropDownResponse {
  final String? text;
  final String? value;
  DropDownResponse({this.text, this.value});
}

class CustomDropdownFormFieldSingle extends StatefulWidget {
  final double? width;
  final String hintText;
  final DropDownResponse? selectedItem;
  final bool isEnabled;
  final List<DropDownResponse>? items;
  final bool isValidator;
  final ValueChanged<DropDownResponse?>? onChanged;

  const CustomDropdownFormFieldSingle({
    super.key,
    this.width,
    required this.hintText,
    this.selectedItem,
    this.isEnabled = true,
    this.items,
    this.isValidator = false,
    this.onChanged,
  });

  @override
  State<CustomDropdownFormFieldSingle> createState() => _CustomDropdownFormFieldSingleState();
}

class _CustomDropdownFormFieldSingleState extends State<CustomDropdownFormFieldSingle> {
  DropDownResponse? _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.selectedItem;
  }

  @override
  void didUpdateWidget(covariant CustomDropdownFormFieldSingle oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync internal state if the parent widget passes down a new value
    if (oldWidget.selectedItem != widget.selectedItem) {
      setState(() {
        _currentValue = widget.selectedItem;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Standard cross-platform responsive width logic (Mobile vs Web)
    double screenWidth = MediaQuery.of(context).size.width;
    double adjustedWidth = widget.width ?? screenWidth;
    if (screenWidth >= 600 && screenWidth < 1024) {
      adjustedWidth = screenWidth * 0.75;
    } else if (screenWidth >= 1024) {
      adjustedWidth = 350.0;
    }

    return IgnorePointer(
      ignoring: !widget.isEnabled,
      child: SizedBox(
        width: widget.width ?? adjustedWidth,
        child: DropdownButtonFormField<DropDownResponse>(
          initialValue: _currentValue,

          hint: Text(widget.hintText),
          isExpanded: true, // Prevents layout overflow on web/desktop environments
          validator: widget.isValidator && widget.isEnabled
              ? (value) {
            if (value == null) return widget.hintText;
            return null;
          }
              : null,
          // The core implementation logic to support cross-platform clearing
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
            // Shows an 'X' button to clear selection if an item is selected
            suffixIcon: _currentValue != null && widget.isEnabled
                ? IconButton(
              icon: const Icon(Icons.clear, size: 20),
              onPressed: () {
                setState(() {
                  _currentValue = null; // Triggers UI clear
                });
                widget.onChanged?.call(null); // Notifies parent form
              },
            )
                : null,
          ),
          // Map elements smoothly to the UI dropdown layout viewport
          items: widget.items?.map((DropDownResponse item) {
            return DropdownMenuItem<DropDownResponse>(
              value: item,
              child: Text(item.text ?? ''),
            );
          }).toList() ?? [],
          onChanged: widget.isEnabled
              ? (DropDownResponse? newValue) {
            setState(() {
              _currentValue = newValue;
            });
            widget.onChanged?.call(newValue);
          }
              : null,
        ),
      ),
    );
  }
}
