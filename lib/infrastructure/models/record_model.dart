/// A record line used by the legacy receipts API scaffold.
class RecordModel {
  final String recordName;
  final double weight;
  final double recordCost;
  final int quantity;
  final double deliveryFee;

  const RecordModel({
    this.recordName = '',
    this.weight = 0,
    this.recordCost = 0,
    this.quantity = 1,
    this.deliveryFee = 0,
  });

  factory RecordModel.fromJson(Map<String, dynamic> json) => RecordModel(
    recordName: json['itemName']?.toString() ?? '',
    weight: (json['weight'] as num?)?.toDouble() ?? 0,
    recordCost: (json['itemCost'] as num?)?.toDouble() ?? 0,
    quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'itemName': recordName,
    'weight': weight,
    'itemCost': recordCost,
    'quantity': quantity,
    'deliveryFee': deliveryFee,
  };
}
