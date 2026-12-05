import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/product/data/measurment_product_model.dart';

class ProductModel extends Equatable {
  String? name;
  String? description;
  List<MeasurementProductModel>? measurements;

  ProductModel({
    this.name,
    this.description,
    this.measurements,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
    if (json['measurements'] != null) {
      measurements = MeasurementProductModel.listFromJson(
        json['measurements'] as List<dynamic>,
      );
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['description'] = description;
    if (measurements != null) {
      data['measurements'] = measurements!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  static List<ProductModel> listFromJson(List<dynamic> json) =>
      json.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();

  @override
  List<Object?> get props => [name, description, measurements];
}
