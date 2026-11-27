class CustomerModel {
  final String customerId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;

  CustomerModel({
    this.customerId = '',
    this.customerName = '',
    this.customerEmail = '',
    this.customerPhone = '',
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) => CustomerModel(
    customerId: json['customerId']?.toString() ?? '',
    customerName: json['customerName']?.toString() ?? '',
    customerEmail: json['customerEmail']?.toString() ?? '',
    customerPhone: json['customerPhone']?.toString() ?? '',
  );

  Map<String, dynamic> toJson() => {
    'customerId': customerId,
    'customerName': customerName,
    'customerEmail': customerEmail,
    'customerPhone': customerPhone,
  };
}