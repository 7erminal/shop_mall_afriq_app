import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mall_afrik/index.dart';

class CartScreen extends StatelessWidget {
  /// When true the screen is rendered inside the main navigation shell and
  /// the back button is hidden.
  final bool embedded;

  /// Called from the empty state. Defaults to popping the cart screen.
  final VoidCallback? onStartShopping;

  const CartScreen({super.key, this.embedded = false, this.onStartShopping});

  void _openCheckout(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bag'),
        leading: embedded
            ? null
            : _BackButton(onTap: () => Navigator.of(context).pop()),
      ),
      body: cart.isEmpty
          ? _EmptyCart(
              onStartShopping: onStartShopping ?? () => Navigator.of(context).pop(),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: cart.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return _CartItemTile(item: item);
                    },
                  ),
                ),
                _SummaryCard(
                  subtotal: cart.subtotal,
                  deliveryFee: cart.deliveryFee,
                  total: cart.total,
                  freeDeliveryThreshold: cart.freeDeliveryThreshold,
                  onCheckout: () => _openCheckout(context),
                ),
              ],
            ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.cardBg,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const SizedBox(
          width: 40,
          height: 40,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final CartItem item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartBloc>();
    final p = item.product;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.divider, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ProductImage(
              imageUrl: p.imageUrl ?? "",
              width: 84,
              height: 96,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        p.name ?? "",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                          height: 1.25,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => cart.remove(item),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppTheme.primarySoft,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          size: 15,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                if (item.variantLabel.isNotEmpty)
                  Text(
                    item.variantLabel,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        Money.format(p.price ?? 0.0),
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ),
                    QuantityStepper(
                      quantity: item.quantity,
                      onIncrement: () => cart.increment(item),
                      onDecrement: () {
                        if (item.quantity <= 1) {
                          cart.remove(item);
                        } else {
                          cart.decrement(item);
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double total;
  final double freeDeliveryThreshold;
  final VoidCallback onCheckout;

  const _SummaryCard({
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.freeDeliveryThreshold,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final remaining =
        (freeDeliveryThreshold - subtotal).clamp(0, double.infinity).toDouble();

    return Container(
      padding: EdgeInsets.fromLTRB(
        18,
        18,
        18,
        14 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (deliveryFee == 0 && subtotal > 0)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: AppTheme.primarySoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.celebration_rounded,
                    size: 18,
                    color: AppTheme.primaryDeep,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You unlocked FREE delivery!',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryDeep,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else if (subtotal > 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add ${Money.format(remaining)} more for FREE delivery',
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: (subtotal / freeDeliveryThreshold).clamp(0.0, 1.0).toDouble(),
                    minHeight: 6,
                    backgroundColor: AppTheme.primarySoft,
                    valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
                  ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          _SummaryRow(label: 'Subtotal', value: Money.format(subtotal)),
          _SummaryRow(
            label: 'Delivery',
            value: deliveryFee == 0 ? 'FREE' : Money.format(deliveryFee),
            valueColor: deliveryFee == 0 ? AppTheme.primaryDark : null,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          _SummaryRow(
            label: 'Total',
            value: Money.format(total),
            bold: true,
          ),
          const SizedBox(height: 14),
          GradientButton(
            label: 'Proceed to Checkout',
            icon: Icons.lock_rounded,
            onTap: onCheckout,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: bold ? 17 : 14,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
      color: valueColor ??
          (bold ? AppTheme.textPrimary : AppTheme.textSecondary),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  final VoidCallback onStartShopping;

  const _EmptyCart({required this.onStartShopping});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: AppTheme.primarySoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 48,
                color: AppTheme.primaryDark,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Your bag is empty',
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fill it up with fresh Afrik style. '
              'Head to the store and pick something you love.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 14,
                height: 1.5,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: 200,
              child: GradientButton(
                label: 'Start Shopping',
                icon: Icons.storefront_rounded,
                onTap: onStartShopping,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
