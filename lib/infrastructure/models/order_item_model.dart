class OrderItemModel {
  final String orderItemId;
  final String itemId;
  final String itemName;
  final String description;
  final double price;
  final String category;
  final String currency;
  final String dateCreated;

  OrderItemModel({
    required this.orderItemId,
    required this.itemId,
    required this.itemName,
    required this.description,
    required this.price,
    required this.category,
    required this.currency,
    required this.dateCreated,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) => OrderItemModel(
    orderItemId: json['OrderItemId']?.toString() ?? '',
    itemId: json['Item']['ItemId']?.toString() ?? '',
    itemName: json['Item']['ItemName']?.toString() ?? '',
    description: json['Item']['Description']?.toString() ?? '',
    price: (json['Item']['Price'] as num?)?.toDouble() ?? 0,
    category: json['Item']['Category']?.toString() ?? '',
    currency: json['Item']['Currency']?.toString() ?? '',
    dateCreated: json['Item']['DateCreated']?.toString() ?? '',
  );

  Map<String, dynamic> toJson() => {
    'OrderItemId': orderItemId,
    'ItemId': itemId,
    'ItemName': itemName,
    'Description': description,
    'Price': price,
    'Category': category,
    'Currency': currency,
    'DateCreated': dateCreated,
  };
}