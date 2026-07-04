import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';

sealed class BillingEvent extends Equatable {
  const BillingEvent();

  @override
  List<Object?> get props => [];
}

/// Fired when the "Select product" dropdown changes.
class SelectedProductChanged extends BillingEvent {
  final DropDownResponse? product;
  const SelectedProductChanged(this.product);

  @override
  List<Object?> get props => [product];
}

/// Fired when the form's "Qty" field changes (the one above the
/// grid, used only to add a new row - not a grid cell).
class FormQtyChanged extends BillingEvent {
  final String qty;
  const FormQtyChanged(this.qty);

  @override
  List<Object?> get props => [qty];
}

/// Fired when the "Billing Date" is picked.
class BillingDateChanged extends BillingEvent {
  final DateTime date;
  const BillingDateChanged(this.date);

  @override
  List<Object?> get props => [date];
}

/// Fired when "Add Item" is tapped. Bloc validates product + qty,
/// appends a new BillingItem, clears those two form fields.
class AddItemRequested extends BillingEvent {
  const AddItemRequested();
}

/// Fired by the grid when a cell is edited directly (qty, rate,
/// tax, disc, or description typed into a TrinaGrid cell).
class UpdateItemField extends BillingEvent {
  final int itemId;
  final String field;
  final String value;

  const UpdateItemField({
    required this.itemId,
    required this.field,
    required this.value,
  });

  @override
  List<Object?> get props => [itemId, field, value];
}

/// Fired when a row's remove button is tapped in the grid.
class RemoveItem extends BillingEvent {
  final int itemId;

  const RemoveItem(this.itemId);

  @override
  List<Object?> get props => [itemId];
}