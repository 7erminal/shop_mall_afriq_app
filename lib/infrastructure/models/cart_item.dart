import 'package:shop_mall_afrik/index.dart';

class CartItem {
  final Product product;
  final String? size;
  final String? color;
  int quantity;

  CartItem({
    required this.product,
    this.size,
    this.color,
    this.quantity = 1,
  });

  double get lineTotal => product.price! * quantity;

  String get variantLabel {
    final parts = [if (size != null && size!.isNotEmpty) size!, if (color != null && color!.isNotEmpty) color!];
    return parts.join(' · ');
  }

  /// Two items are the same line when they share product + size + color.
  String get _key =>
      '${product.id}|${size ?? ''}|${color ?? ''}';

  bool sameAs(CartItem other) => _key == other._key;
}
