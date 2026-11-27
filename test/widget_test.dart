import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shop_mall_afrik/index.dart';
import 'package:shop_mall_afrik/main.dart';

void main() {
  Widget buildApp() => MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => systemBloc),
          ChangeNotifierProvider(create: (_) => CartBloc()),
        ],
        child: const MyApp(),
      );

  testWidgets('App boots to the ShopMall Afrik splash screen', (tester) async {
    await tester.pumpWidget(buildApp());
    await tester.pump();

    expect(find.text('ShopMall Afrik'), findsOneWidget);
    expect(find.text('Style that speaks Afrik'), findsOneWidget);

    // Let the splash timer elapse so no timers are left pending.
    await tester.pump(const Duration(seconds: 2));
  });

  test('CartBloc merges matching variants and computes totals', () {
    final cart = CartBloc();
    final product = const Product(
      id: 'test',
      name: 'Test Product',
      price: 100,
      sizes: ['M'],
    );
    final size = product.sizes!.first;

    cart.add(product, quantity: 2, size: size);
    cart.add(product, quantity: 1, size: size);

    expect(cart.items.length, 1, reason: 'identical variants should merge');
    expect(cart.totalItems, 3);

    cart.decrement(cart.items.first);
    expect(cart.totalItems, 2);
    expect(cart.subtotal, closeTo((product.price ?? 0) * 2, 0.001));

    cart.remove(cart.items.first);
    expect(cart.isEmpty, isTrue);
  });

  test('ShopRepository returns filtered products per category', () {
    final repo = ShopRepository.instance;

    expect(repo.productsFor('all').length, repo.products.length);
    expect(
      repo.productsFor('women').every((p) => p.category == 'women'),
      isTrue,
    );
    expect(repo.productById('s1')?.name, contains('Sneakers'));
  });
}
