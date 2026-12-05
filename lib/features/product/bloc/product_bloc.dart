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
      final measurements= MeasurementModel.listFromJson(response);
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

  void _onResetForm(
    ResetProductFormEvent event,
    Emitter<ProductState> emit,
  ) {
    emit(const ProductState());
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
 final measurements= MeasurementModel.listFromJson(response);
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
}
