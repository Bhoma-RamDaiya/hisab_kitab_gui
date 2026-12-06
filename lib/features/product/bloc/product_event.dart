import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/product/data/measurement_model.dart';
import 'package:hisab_kitab/features/product/data/product_model.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class GetMeasurementsEvent extends ProductEvent {
  final int organizationId;

  const GetMeasurementsEvent(this.organizationId);

  @override
  List<Object?> get props => [organizationId];
}

class ProductNameChanged extends ProductEvent {
  final String name;

  const ProductNameChanged(this.name);

  @override
  List<Object?> get props => [name];
}

class ProductDescriptionChanged extends ProductEvent {
  final String description;

  const ProductDescriptionChanged(this.description);

  @override
  List<Object?> get props => [description];
}

class ProductMeasurementSelected extends ProductEvent {
  final dynamic measurement;

  const ProductMeasurementSelected(this.measurement);

  @override
  List<Object?> get props => [measurement];
}

class ProductSwitchChanged extends ProductEvent {
  final bool isActive;

  const ProductSwitchChanged(this.isActive);

  @override
  List<Object?> get props => [isActive];
}

class ResetProductFormEvent extends ProductEvent {
  const ResetProductFormEvent();
}
class MeasurementNameAndUnitChanged extends ProductEvent {
  final String ?measurementName;
  final String? unitName;
  const MeasurementNameAndUnitChanged({ this.measurementName,  this.unitName});
}
class SaveNewMeasurement extends ProductEvent {
  final String ?measurementName;
  final String? unitName;
  final int organizationId;
  const SaveNewMeasurement( this.organizationId,{ this.measurementName,  this.unitName,});
}

class AddMeasurementToProduct extends ProductEvent {
 final MeasurementModel measurementModel;
  const AddMeasurementToProduct( this.measurementModel,);
}

class GetProductsEvent extends ProductEvent {
  final int organizationId;
  const GetProductsEvent(this.organizationId);

  @override
  List<Object?> get props => [organizationId];
}

class InitProductFormEvent extends ProductEvent {
  final ProductModel? product;
  const InitProductFormEvent({this.product});

  @override
  List<Object?> get props => [product];
}

class UpdateProduct extends ProductEvent {
  const UpdateProduct();
}
class AddProduct extends ProductEvent {
  const AddProduct();
}