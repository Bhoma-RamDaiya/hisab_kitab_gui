import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/product/bloc/product_event.dart';
import 'package:hisab_kitab/features/product/bloc/product_state.dart';
import 'package:hisab_kitab/features/product/data/measurement_model.dart';
import 'package:hisab_kitab/features/product/data/measurment_product_model.dart';
import 'package:hisab_kitab/features/product/data/product_model.dart';
import 'package:hisab_kitab/features/product/data/product_repository.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _repository;

  ProductBloc(this._repository) : super(const ProductState()) {
    on<GetMeasurementsEvent>(_onGetMeasurements);
    on<ProductNameChanged>(_onNameChanged);
    on<ProductDescriptionChanged>(_onDescriptionChanged);
    on<ProductMeasurementSelected>(_onMeasurementSelected);
    on<ProductSwitchChanged>(_onSwitchChanged);
    on<ResetProductFormEvent>(_onResetForm);
    on<MeasurementNameAndUnitChanged>(_onMeasurementNameAndUnitChanged);
    on<SaveNewMeasurement>(_onSaveNewMeasurement);
    on<AddMeasurementToProduct>(_onAddMeasurementToProduct);
    on<AddProduct>(_onAddProduct);
    on<GetProductsEvent>(_onGetProducts);
    on<InitProductFormEvent>(_onInitProductForm);
    on<UpdateProduct>(_onUpdateProduct);
  }



  Future<void> _onGetMeasurements(
    GetMeasurementsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(
      measurementStatus: MeasurementStatus.loading,
      clearMeasurementError: true,
    ));
    try {
      final response = await _repository.getMeasurements(event.organizationId);
      final rawMeasurements = MeasurementModel.listFromJson(response);
      final selectedIds = state.editingProduct?.measurements
              ?.where((m) => m.required == true && m.measurementId != null)
              .map((m) => m.measurementId!)
              .toSet() ??
          <int>{};
      final measurements = rawMeasurements
          .map((m) => m.copyWith(isSelect: selectedIds.contains(m.id)))
          .toList();
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.success,
        measurements: measurements,
      ));
    } catch (e) {
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.error,
        measurementError: e.toString(),
      ));
    }
  }

  void _onNameChanged(
    ProductNameChanged event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(productName: event.name));
  }

  void _onDescriptionChanged(
    ProductDescriptionChanged event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(productDescription: event.description));
  }

  void _onMeasurementSelected(
    ProductMeasurementSelected event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(selectedMeasurement: event.measurement));
  }

  void _onSwitchChanged(
    ProductSwitchChanged event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(isActive: event.isActive));
  }

  void _onInitProductForm(
    InitProductFormEvent event,
    Emitter<ProductState> emit,
  ) {
    final p = event.product;
    if (p == null) {
      emit(state.copyWith(
        productName: '',
        productDescription: '',
        clearSelectedMeasurement: true,
        isActive: true,
        measurementName: '',
        measurementUnit: '',
        isProductSaved: false,
        clearMeasurementError: true,
        clearEditingProduct: true,
      ));
    } else {
      emit(state.copyWith(
        productName: p.name ?? '',
        productDescription: p.description ?? '',
        isActive: p.active ?? true,
        isProductSaved: false,
        clearMeasurementError: true,
        editingProduct: p,
      ));
    }
  }

  void _onResetForm(
    ResetProductFormEvent event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(
      productName: '',
      productDescription: '',
      clearSelectedMeasurement: true,
      isActive: true,
      measurementName: '',
      measurementUnit: '',
      isProductSaved: false,
      clearMeasurementError: true,
    ));
  }
  void _onMeasurementNameAndUnitChanged(
      MeasurementNameAndUnitChanged event,
      Emitter<ProductState> emit,
      ) {
    emit(
      state.copyWith(
        measurementName: event.measurementName ?? state.measurementName,
        measurementUnit: event.unitName ?? state.measurementUnit,
      ),
    );
  }

  Future<void> _onSaveNewMeasurement(
      SaveNewMeasurement event,
      Emitter<ProductState> emit,
      ) async {
    try {
      final response = await _repository.saveMeasurement(
        event.organizationId,
        measurementName: event.measurementName ?? '',
        measurementUnit: event.unitName ?? '',
      );

      if (response.statusCode == 200) {
        final response = await _repository.getMeasurements(
          event.organizationId,
        );
        final selectedIds = state.measurements
            .where((m) => m.isSelect && m.id != null)
            .map((m) => m.id!)
            .toSet();
        final measurements = MeasurementModel.listFromJson(response)
            .map((m) => m.copyWith(isSelect: selectedIds.contains(m.id)))
            .toList();
        emit(state.copyWith(
          measurementStatus: MeasurementStatus.success,
          measurements:measurements ,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.error,
        measurementError: e.toString(),
      ));
    }
  }

  void _onAddMeasurementToProduct(
    AddMeasurementToProduct event,
    Emitter<ProductState> emit,
  ) {
    final target = event.measurementModel;
    final updatedMeasurements = state.measurements.map((item) {
      final isMatch = target.id != null ? item.id == target.id : item == target;
      if (isMatch) {
        return item.copyWith(isSelect: !item.isSelect);
      }
      return item;
    }).toList();

    emit(state.copyWith(measurements: updatedMeasurements));
  }
  void _onAddProduct(
    AddProduct event,
    Emitter<ProductState> emit,
  ) async {
    try{
      final ProductModel model = ProductModel(
          name: state.productName,
          description: state.productDescription,
          measurements: state.measurements.map((e) {
            return MeasurementProductModel(
              displayOrder: e.id,
              measurementId: e.id,
              required: e.isSelect,
            );
          }).toList()
      );
      final int organisationId = state.measurements.firstOrNull
          ?.organizationId ?? 0;
      final response = await _repository.saveProduct(
          organisationId, productModel: model);
      if(response.statusCode==200){
        emit(state.copyWith(
          measurementStatus: MeasurementStatus.success,
          isProductSaved: true,
        ));
      }
    }catch(e){
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.error,
        measurementError: e.toString(),
      ));

    }
  }
  Future<void> _onUpdateProduct(
    UpdateProduct event,
    Emitter<ProductState> emit,
  ) async {
    try {
      final productId = state.editingProduct?.id ?? 0;
      final orgId = state.editingProduct?.organizationId ??
          state.measurements.firstOrNull?.organizationId ??
          0;
      final model = ProductModel(
        name: state.productName,
        description: state.productDescription,
        measurements: state.measurements.map((e) {
          return MeasurementProductModel(
            displayOrder: e.id,
            measurementId: e.id,
            required: e.isSelect,
          );
        }).toList(),
      );

      final response = await _repository.updateProduct(
        orgId,
        productId,
        productModel: model,
      );

      if (response.statusCode == 200) {
        final productsResponse = await _repository.getProducts(orgId);
        final rawList = (productsResponse.data['data'] as List<dynamic>?) ?? [];
        final products = ProductModel.listFromJson(rawList);
        emit(state.copyWith(
          measurementStatus: MeasurementStatus.success,
          isProductSaved: true,
          products: products,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.error,
        measurementError: e.toString(),
      ));
    }
  }

void _onGetProducts(
GetProductsEvent event,
Emitter<ProductState> emit,
) async {
    try{
      final response = await _repository.getProducts(event.organizationId);
      if(response.statusCode==200){
        if(response.data['data']!=null||(response.data['data'] as List).isNotEmpty){
          final productList = ProductModel.listFromJson(response.data['data']);
          emit(state.copyWith(
            measurementStatus: MeasurementStatus.success,
            products: productList
          ));
        } else {
          emit(state.copyWith(
              measurementStatus: MeasurementStatus.success,
              products: [],
          ));
        }
      }
    }catch(e){
      emit(state.copyWith(
        measurementStatus: MeasurementStatus.error,
        measurementError: e.toString(),
      ));
    }
}


}
