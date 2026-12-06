import 'package:equatable/equatable.dart';
import 'package:hisab_kitab/features/product/data/measurment_product_model.dart';

class ProductModel extends Equatable {
  int? id;
  int? organizationId;
  String? name;
  String? description;
  bool? active;
  List<MeasurementProductModel>? measurements;

  ProductModel({
    this.id,
    this.organizationId,
    this.name,
    this.description,
    this.active,
    this.measurements,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    organizationId = json['organizationId'];
    name = json['name'];
    description = json['description'];
    active = json['active'];
    if (json['measurements'] != null) {
      measurements = MeasurementProductModel.listFromJson(
        json['measurements'] as List<dynamic>,
      );
    }
  }

  Map<String, dynamic> toJson({bool includeIds = false}) {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (includeIds) {
      if (id != null) data['id'] = id;
      if (organizationId != null) data['organizationId'] = organizationId;
      if (active != null) data['active'] = active;
    }
    data['name'] = name;
    data['description'] = description;
    if (measurements != null) {
      data['measurements'] =
          measurements!.map((v) => v.toJson(includeAll: includeIds)).toList();
    }
    return data;
  }

  static List<ProductModel> listFromJson(List<dynamic> json) =>
      json.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();

  @override
  List<Object?> get props => [
        id,
        organizationId,
        name,
        description,
        active,
        measurements,
      ];
}
