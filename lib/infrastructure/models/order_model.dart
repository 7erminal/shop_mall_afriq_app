import 'package:shop_mall_afrik/index.dart';

/// An order line used by the legacy receipts API scaffold.
class OrderModel {
  final String? orderId;
  final String? orderNumber;
  final String? currency;
  final CustomerModel? customer;
  final String? orderName;
  final double? weight;
  final double? orderCost;
  final int? quantity;
  final double? deliveryFee;
  final String? orderDate;
  final List<OrderItemModel>? orderDetails;

  OrderModel({
    this.orderId ='',
    this.orderName = '',
    this.weight = 0,
    this.orderCost = 0,
    this.quantity = 1,
    this.deliveryFee = 0,
    this.orderNumber = '',
    required this.currency,
    this.customer,
    required this.orderDetails,
    this.orderDate = '',

  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    orderName: json['OrderName']?.toString() ?? '',
    orderNumber: json['OrderNumber']?.toString() ?? '',
    weight: (json['Weight'] as num?)?.toDouble() ?? 0,
    orderCost: (json['Cost'] as num?)?.toDouble() ?? 0,
    quantity: (json['Quantity'] as num?)?.toInt() ?? 1,
    deliveryFee: (json['DeliveryFee'] as num?)?.toDouble() ?? 0,
    currency: json['Currency']?.toString() ?? '',
    customer: json['Customer'] != null
        ? CustomerModel.fromJson(json['Customer'] as Map<String, dynamic>)
        : null,
    orderDetails: json['OrderDetails'] != null
        ? (json['OrderDetails'] as List<dynamic>)
            .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
            .toList()
        : [],
    orderDate: json['DateCreated']?.toString() ?? '',
  );

  Map<String, dynamic> toJson() => {
    'OrderName': orderName,
    'OrderNumber': orderNumber,
    'Weight': weight,
    'Cost': orderCost,
    'Quantity': quantity,
    'DeliveryFee': deliveryFee,
  };
}
