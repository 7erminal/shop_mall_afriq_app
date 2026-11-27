import 'package:shop_mall_afrik/index.dart';

class Product {
  final String? id;
  final String? name;
  final String? category;
  final String? description;
  final double? price;
  final double? oldPrice;
  final double? costPrice;
  final double? rating;
  final int?  ratingCount;
  final int?  sold;
  final String? imageUrl;
  final List<String>? gallery;
  final List<String>? sizes;
  final List<String>? colors;
  final List<FeatureModel>? features;
  final List<PurposeModel>? purposes;
  final String? badge;
  final bool? inStock;
  final int? deliveryDays;
  final bool? isNew;

  const Product({
    this.id,
    this.name,
    this.category,
    this.description,
    this.price,
    this.oldPrice,
    this.costPrice,
    this.rating,
    this.ratingCount,
    this.sold,
    this.imageUrl,
    this.gallery,
    this.sizes,
    this.colors,
    this.badge,
    this.inStock = true,
    this.deliveryDays = 3,
    this.isNew = false,
    this.features,
    this.purposes
  });

  double get discountPercent {
    if (oldPrice == null || oldPrice! <= 0) return 0;
    final pct = ((oldPrice! - price!) / oldPrice!) * 100;
    return pct.clamp(0, 100);
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['ProductId']?.toString() ?? '',
      name: json['ProductName']?.toString() ?? '',
      category: json['Category']['CategoryName']?.toString() ?? '',
      description: json['Description']?.toString() ?? '',
      price: (json['ProductPrice'] as num?)?.toDouble() ?? 0,
      oldPrice: (json['ProductOldPrice'] as num?)?.toDouble(),
      costPrice: (json['ProductCostPrice'] as num?)?.toDouble(),
      rating: (json['Rating'] as num?)?.toDouble() ?? 0,
      ratingCount: (json['RatingCount'] as num?)?.toInt() ?? 0,
      sold: (json['Sold'] as num?)?.toInt() ?? 0,
      imageUrl: json['ImageUrl']?.toString() ?? '',
      gallery: List<String>.from(json['Gallery'] ?? []),
      sizes: List<String>.from(json['AvailableSizes'] ?? []),
      colors: List<String>.from(json['AvailableColors'] ?? []),
      badge: json['Badge']?.toString(),
      inStock: json['InStock'] as bool? ?? true,
      deliveryDays: (json['DeliveryDays'] as num?)?.toInt() ?? 3,
      isNew: json['IsNew'] as bool? ?? false,
      features: (json['Features'] as List<dynamic>?)
          ?.map((e) => FeatureModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      purposes: (json['Purposes'] as List<dynamic>?)
          ?.map((e) => PurposeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'oldPrice': oldPrice,
      'costPrice': costPrice,
      'rating': rating,
      'ratingCount': ratingCount,
      'sold': sold,
      'imageUrl': imageUrl,
      'gallery': gallery,
      'sizes': sizes,
      'colors': colors,
      'badge': badge,
      'inStock': inStock,
      'deliveryDays': deliveryDays,
      'isNew': isNew,
    };
  }
}
