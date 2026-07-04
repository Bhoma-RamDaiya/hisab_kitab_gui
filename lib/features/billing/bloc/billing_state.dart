import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/features/billing/model/invoice_model.dart';


class BillingState extends Equatable {
  final DropDownResponse? selectedProduct;
  final String qtyInput;
  final DateTime? billingDate;
  final String? formError;
  final List<InvoiceModel> items;

  const BillingState({
    this.selectedProduct,
    this.qtyInput = '',
    this.billingDate,
    this.formError,
    this.items = const [],
  });

  double get subtotal =>
      items.fold(0, (sum, item) => sum + ((item.qty??0) * (item.rate??0)));

  double get totalDiscount => items.fold(0, (sum, item) {
    final total = (item.qty??0) * (item.rate??0);
    return sum + (total * ((item.qty??0) / 100));
  });

  double get totalTax => items.fold(0, (sum, item) {
    final total = (item.qty??0) *( item.rate??0);
    final discVal = total * ((item.rate??0) / 100);
    return sum + ((total - discVal) * ((item.qty??0) / 100));
  });

  double get grandTotal => subtotal - totalDiscount + totalTax;

  BillingState copyWith({
    DropDownResponse? selectedProduct,
    String? qtyInput,
    DateTime? billingDate,
    String? formError,
    List<InvoiceModel>? items,
    bool clearSelectedProduct = false,
    bool clearFormError = false,
  }) {
    return BillingState(
      selectedProduct:
      clearSelectedProduct ? null : (selectedProduct ?? this.selectedProduct),
      qtyInput: qtyInput ?? this.qtyInput,
      billingDate: billingDate ?? this.billingDate,
      formError: clearFormError ? null : (formError ?? this.formError),
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props =>
      [selectedProduct, qtyInput, billingDate, formError, items];
}