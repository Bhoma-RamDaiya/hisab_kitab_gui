import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/product/data/measurement_model.dart';
import 'package:hisab_kitab/features/product/data/product_model.dart';

enum MeasurementStatus { initial, loading, success, error }

class ProductState extends Equatable {
  final MeasurementStatus measurementStatus;
  final List<MeasurementModel> measurements;
  final String? measurementError;
  final String productName;
  final String productDescription;
  final dynamic selectedMeasurement;
  final bool isActive;
  final String measurementName ;
  final String measurementUnit ;
  final List<MeasurementModel> addToMeasurementProduct;
  final bool isProductSaved;
  final List<ProductModel> products;
  final bool isProductsLoading;
  final ProductModel? editingProduct;


  const ProductState({
    this.measurementStatus = MeasurementStatus.initial,
    this.measurements = const [],
    this.measurementError,
    this.productName = '',
    this.productDescription = '',
    this.selectedMeasurement,
    this.isActive = true,
    this.measurementName='',
    this.measurementUnit='',
    this.addToMeasurementProduct=const <MeasurementModel>[],
    this.isProductSaved = false,
    this.products = const [],
    this.isProductsLoading = false,
    this.editingProduct,
  });

  ProductState copyWith({
    MeasurementStatus? measurementStatus,
    List<MeasurementModel>? measurements,
    String? measurementError,
    bool clearMeasurementError = false,
    String? productName,
    String? productDescription,
    dynamic selectedMeasurement,
    bool clearSelectedMeasurement = false,
     String? measurementName ,
     String ?measurementUnit ,
    bool? isActive,
     List<MeasurementModel>? addToMeasurementProduct,
     bool? isProductSaved,
     List<ProductModel>? products,
     bool? isProductsLoading,
     ProductModel? editingProduct,
     bool clearEditingProduct = false,
  }) {
    return ProductState(
      measurementStatus: measurementStatus ?? this.measurementStatus,
      measurements: measurements ?? this.measurements,
      measurementError:
          clearMeasurementError ? null : (measurementError ?? this.measurementError),
      productName: productName ?? this.productName,
      productDescription: productDescription ?? this.productDescription,
      selectedMeasurement: clearSelectedMeasurement
          ? null
          : (selectedMeasurement ?? this.selectedMeasurement),
      measurementName: measurementName??this.measurementName,
      measurementUnit: measurementUnit??this.measurementUnit,
      isActive: isActive ?? this.isActive,
      addToMeasurementProduct: addToMeasurementProduct ?? this.addToMeasurementProduct,
      isProductSaved: isProductSaved ?? this.isProductSaved,
      products: products ?? this.products,
      isProductsLoading: isProductsLoading ?? this.isProductsLoading,
      editingProduct: clearEditingProduct ? null : (editingProduct ?? this.editingProduct),
    );
  }

  @override
  List<Object?> get props => [
        measurementStatus,
        measurements,
        measurementError,
        productName,
        productDescription,
        selectedMeasurement,
        isActive,
    measurementName,
    measurementUnit,
    addToMeasurementProduct,
    isProductSaved,
    products,
    isProductsLoading,
    editingProduct,
      ];
}
