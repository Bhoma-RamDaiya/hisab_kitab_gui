import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_event.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_state.dart';
import 'package:hisab_kitab/features/billing/model/invoice_model.dart';

class BillingBloc extends Bloc<BillingEvent, BillingState> {
  int _idCounter = 0;

  BillingBloc()
      : super(
    BillingState(
      items: [
      ],
    ),
  ) {
    on<SelectedProductChanged>(_onProductChanged);
    on<FormQtyChanged>(_onQtyChanged);
    on<BillingDateChanged>(_onDateChanged);
    on<AddItemRequested>(_onAddItem);
    on<UpdateItemField>(_onUpdateItemField);
    on<RemoveItem>(_onRemoveItem);
  }

  void _onProductChanged(SelectedProductChanged event, Emitter<BillingState> emit) {
    emit(state.copyWith(selectedProduct: event.product, clearFormError: true));
  }

  void _onQtyChanged(FormQtyChanged event, Emitter<BillingState> emit) {
    emit(state.copyWith(qtyInput: event.qty, clearFormError: true));
  }

  void _onDateChanged(BillingDateChanged event, Emitter<BillingState> emit) {
    emit(state.copyWith(billingDate: event.date));
  }

  void _onAddItem(AddItemRequested event, Emitter<BillingState> emit) {
    final product = state.selectedProduct;
    final qty = int.tryParse(state.qtyInput);

    if (product == null || product.text == null) {
      emit(state.copyWith(formError: 'Please select a product'));
      return;
    }
    if (qty == null || qty <= 0) {
      emit(state.copyWith(formError: 'Please enter a valid quantity'));
      return;
    }

    final newItem = InvoiceModel(
      id: _idCounter++,
      productName: product.text!,
      qty: qty.toDouble(),
      rate: 0,
    );

    emit(
      state.copyWith(
        items: [...state.items, newItem],
        qtyInput: '',
        clearSelectedProduct: true,
        clearFormError: true,
      ),
    );
  }

  void _onUpdateItemField(
      UpdateItemField event,
      Emitter<BillingState> emit,
      ) {
    final updated = state.items.map((item) {
      if (item.id != event.itemId) return item;

      switch (event.field) {
        case 'desc':
          item.productName = event.value;
          break;

        case 'qty':
          final v = double.tryParse(event.value);
          if (v != null) {
            item.qty = v;
          }
          break;

        case 'rate':
          final v = double.tryParse(event.value);
          if (v != null) {
            item.rate = v;
          }
          break;
      }

      return item;
    }).toList();

    emit(state.copyWith(items: updated));
  }

  void _onRemoveItem(RemoveItem event, Emitter<BillingState> emit) {
    emit(state.copyWith(items: state.items.where((i) => i.id != event.itemId).toList()));
  }
}