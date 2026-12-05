import 'package:equatable/equatable.dart';

class MeasurementProductModel extends Equatable {
  int? measurementId;
  bool? required;
  int? displayOrder;

  MeasurementProductModel({
    this.measurementId,
    this.required,
    this.displayOrder,
  });

  MeasurementProductModel.fromJson(Map<String, dynamic> json) {
    measurementId = json['measurementId'];
    required = json['required'];
    displayOrder = json['displayOrder'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
  List<Object?> get props => [measurementId, required, displayOrder];
}
