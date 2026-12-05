import 'package:equatable/equatable.dart';

class MeasurementModel extends Equatable{
  int? id;
  int? organizationId;
  String? name;
  String? unit;
  String? description;
  bool? active;
  bool isSelect = false;

  MeasurementModel(
      {this.id,
        this.organizationId,
        this.name,
        this.unit,
        this.description,
        this.active,
        this.isSelect = false});

  MeasurementModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    organizationId = json['organizationId'];
    name = json['name'];
    unit = json['unit'];
    description = json['description'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['organizationId'] = organizationId;
    data['name'] = name;
    data['unit'] = unit;
    data['description'] = description;
    data['active'] = active;
    return data;
  }

  MeasurementModel copyWith({
    int? id,
    int? organizationId,
    String? name,
    String? unit,
    String? description,
    bool? active,
    bool isSelect = false,
  }) {
    return MeasurementModel(
      id: id ?? this.id,
      name: name ?? this.name,
      organizationId: organizationId ?? this.organizationId,
      unit: unit ?? this.unit,
      description: description ?? this.description,
      active: active ?? this.active,
      isSelect: isSelect ?? this.isSelect,
    );
  }
  static List<MeasurementModel> listFromJson(List<dynamic> json) =>
      json.map((e) => MeasurementModel.fromJson(e as Map<String, dynamic>)).toList();

  @override
  List<Object?> get props => [
   id,
  organizationId,
   name,
   unit,
   description,
 active,
   isSelect,
  ];
}