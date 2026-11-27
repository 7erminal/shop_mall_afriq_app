import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

/// Holds the shopping cart state and exposes derived totals.
class CartBloc extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalItems => _items.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.fold(0.0, (sum, i) => sum + i.lineTotal);

  /// Free delivery on orders at or above this value.
  double get freeDeliveryThreshold => 300;

  double get deliveryFee =>
      subtotal == 0 || subtotal >= freeDeliveryThreshold ? 0 : 15;

  double get total => subtotal + deliveryFee;

  /// Adds a product to the cart, merging identical variants (product+size+color).
  void add(Product product, {int quantity = 1, String? size, String? color}) {
    final incoming = CartItem(
      product: product,
      size: size,
      color: color,
      quantity: quantity,
    );

    for (var i = 0; i < _items.length; i++) {
      if (_items[i].sameAs(incoming)) {
        _items[i].quantity += quantity;
        notifyListeners();
        return;
      }
    }

    _items.add(incoming);
    notifyListeners();
  }

  void increment(CartItem item) {
    final index = _items.indexOf(item);
    if (index == -1) return;
    _items[index].quantity++;
    notifyListeners();
  }

  void decrement(CartItem item) {
    final index = _items.indexOf(item);
    if (index == -1) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
      notifyListeners();
    }
  }

  void remove(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
