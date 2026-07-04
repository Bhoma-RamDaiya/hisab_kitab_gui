import 'package:equatable/equatable.dart';

class InvoiceModel extends Equatable {
  int ?id;
  String? productName;
  int? productId;
  double? qty;
  double? rate;

  InvoiceModel({
    this.id,
    this.productName,
    this.productId,
    this.qty,
    this.rate,
  });
  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      productName: json['productName'],
      productId: json['productId'],
      qty: (json['qty'] as num?)?.toDouble(),
      rate: (json['rate'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'productId': productId,
      'qty': qty,
      'rate': rate,
    };
  }
  @override
  List<Object?> get props => [
    id,
    productName,
    productId,
    qty,
    rate,
  ];
}
