import 'package:equatable/equatable.dart';

class MeasurementProductModel extends Equatable {
  int? id;
  int? measurementId;
  String? measurementName;
  String? unit;
  bool? required;
  int? displayOrder;

  MeasurementProductModel({
    this.id,
    this.measurementId,
    this.measurementName,
    this.unit,
    this.required,
    this.displayOrder,
  });

  MeasurementProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    measurementId = json['measurementId'];
    measurementName = json['measurementName'];
    unit = json['unit'];
    required = json['required'];
    displayOrder = json['displayOrder'];
  }

  Map<String, dynamic> toJson({bool includeAll = false}) {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (includeAll) {
      if (id != null) data['id'] = id;
      if (measurementName != null) data['measurementName'] = measurementName;
      if (unit != null) data['unit'] = unit;
    }
    data['measurementId'] = measurementId;
    data['required'] = required;
    data['displayOrder'] = displayOrder;
    return data;
  }

  static List<MeasurementProductModel> listFromJson(List<dynamic> json) =>
      json
          .map((e) => MeasurementProductModel.fromJson(e as Map<String, dynamic>))
          .toList();

  @override
  List<Object?> get props => [
        id,
        measurementId,
        measurementName,
        unit,
        required,
        displayOrder,
      ];
}
