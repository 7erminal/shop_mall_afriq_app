import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mall_afrik/index.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final PageController _galleryCtrl;
  int _imageIndex = 0;
  String? _size;
  String? _color;
  int _quantity = 1;
  bool _fav = false;
  bool _expanded = false;

  Product get p => widget.product;

  @override
  void initState() {
    super.initState();
    _galleryCtrl = PageController();
    _size = p.sizes!.isNotEmpty ? p.sizes!.first : null;
    _color = p.colors!.isNotEmpty ? p.colors!.first : null;
  }

  @override
  void dispose() {
    _galleryCtrl.dispose();
    super.dispose();
  }

  void _addToCart({bool navigate = false}) {
    final cart = context.read<CartBloc>();
    cart.add(p, quantity: _quantity, size: _size, color: _color);

    if (navigate) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: AppTheme.primary,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Added to bag — ${p.name}',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
              child: const Text(
                'VIEW',
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gallery = p.gallery!.isNotEmpty ? p.gallery! : [p.imageUrl];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 420,
            backgroundColor: AppTheme.cardBg,
            surfaceTintColor: Colors.transparent,
            leading: _RoundAction(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: () => Navigator.of(context).pop(),
            ),
            actions: [
              _RoundAction(
                icon: _fav
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: _fav ? AppTheme.sale : null,
                onTap: () => setState(() => _fav = !_fav),
              ),
              const SizedBox(width: 10),
              const Padding(
                padding: EdgeInsets.only(right: 14),
                child: _RoundAction(icon: Icons.share_outlined),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  PageView.builder(
                    controller: _galleryCtrl,
                    itemCount: gallery.length,
                    onPageChanged: (i) => setState(() => _imageIndex = i),
                    itemBuilder: (context, index) {
                      final image = ProductImage(
                        imageUrl: gallery[index]!,
                        fit: BoxFit.cover,
                      );
                      // Only the first image carries the Hero tag shared with
                      // the product card on the home grid.
                      if (index == 0) {
                        return Hero(tag: 'product-${p.id}', child: image);
                      }
                      return image;
                    },
                  ),
                  // discount ribbon
                  Positioned(
                    left: 16,
                    top: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.sale,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Text(
                        p.discountPercent >= 5
                            ? '${p.discountPercent.round()}% OFF'
                            : (p.badge ?? 'NEW'),
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  // image counter
                  if (gallery.length > 1)
                    Positioned(
                      right: 14,
                      bottom: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_imageIndex + 1}/${gallery.length}',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---- info card ----
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                  decoration: BoxDecoration(
                    color: AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _CategoryTag(name: p.category!),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primarySoft,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 15,
                                  color: AppTheme.gold,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  Money.rating(p.rating ?? 0),
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                Text(
                                  ' (${Money.intWithCommas(p.ratingCount ?? 0)})',
                                  style: const TextStyle(
                                    fontFamily: AppTheme.fontFamily,
                                    fontSize: 12,
                                    color: AppTheme.textHint,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        p.name ?? "",
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary,
                          height: 1.2,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            Money.format(p.price ?? 0),
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.primaryDark,
                            ),
                          ),
                          const SizedBox(width: 10),
                          if (p.oldPrice != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: Text(
                                Money.format(p.oldPrice!),
                                style: const TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontSize: 15,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: AppTheme.textHint,
                                  color: AppTheme.textHint,
                                ),
                              ),
                            ),
                          const Spacer(),
                          Text(
                            '${Money.intWithCommas(p.sold ?? 0)} sold',
                            style: const TextStyle(
                              fontFamily: AppTheme.fontFamily,
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ---- size & colour ----
                if (p.sizes!.isNotEmpty)
                  _OptionsSection(
                    title: 'Select size',
                    child: Wrap(
                      spacing: 9,
                      runSpacing: 9,
                      children: p.sizes!.map((s) {
                        final sel = s == _size;
                        return _SizeChip(
                          label: s,
                          selected: sel,
                          onTap: () => setState(() => _size = s),
                        );
                      }).toList(),
                    ),
                  ),
                if (p.colors!.isNotEmpty)
                  _OptionsSection(
                    title: 'Select colour',
                    child: Wrap(
                      spacing: 14,
                      runSpacing: 10,
                      children: p.colors!.map((c) {
                        final sel = c == _color;
                        return _ColorDot(
                          color: hexColor(c),
                          selected: sel,
                          onTap: () => setState(() => _color = c),
                        );
                      }).toList(),
                    ),
                  ),

                // ---- quantity + delivery ----
                _OptionsSection(
                  title: 'Quantity',
                  child: Row(
                    children: [
                      QuantityStepper(
                        quantity: _quantity,
                        onIncrement: () => setState(
                          () => _quantity = _quantity >= 99 ? 99 : _quantity + 1,
                        ),
                        onDecrement: () => setState(
                          () => _quantity = _quantity <= 1 ? 1 : _quantity - 1,
                        ),
                      ),
                      const Spacer(),
                      _DeliveryPill(
                        icon: Icons.local_shipping_rounded,
                        label: 'Delivery in ${p.deliveryDays} days',
                      ),
                    ],
                  ),
                ),

                // ---- description ----
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        alignment: Alignment.topCenter,
                        child: Text(
                          p.description ?? "",
                          maxLines: _expanded ? null : 4,
                          overflow: _expanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 14,
                            height: 1.55,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _expanded = !_expanded),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _expanded ? 'Show less' : 'Read more',
                              style: const TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.primaryDark,
                              ),
                            ),
                            Icon(
                              _expanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 18,
                              color: AppTheme.primaryDark,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // ---- sticky CTA ----
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
          18,
          12,
          18,
          12 + MediaQuery.of(context).padding.bottom,
        ),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 11,
                    color: AppTheme.textHint,
                  ),
                ),
                Text(
                  Money.format((p.price ?? 0) * _quantity),
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: SizedBox(
                height: 52,
                child: GradientButton(
                  label: 'Buy Now',
                  icon: Icons.bolt_rounded,
                  onTap: () => _addToCart(navigate: true),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Material(
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: _addToCart,
                child: const SizedBox(
                  width: 52,
                  height: 52,
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    color: AppTheme.primaryDeep,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;

  const _RoundAction({required this.icon, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.cardBg,
      shape: const CircleBorder(),
      elevation: 1,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(
            icon,
            size: 19,
            color: color ?? AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _CategoryTag extends StatelessWidget {
  final String name;

  const _CategoryTag({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        name.toUpperCase(),
        style: const TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: AppTheme.primaryDeep,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _OptionsSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _OptionsSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _SizeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SizeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppTheme.primary : AppTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? AppTheme.primary : AppTheme.divider,
          width: 1.4,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppTheme.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _ColorDot({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 36,
        height: 36,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? AppTheme.primary : AppTheme.divider,
            width: 2,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }
}

class _DeliveryPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DeliveryPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.primaryDeep),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryDeep,
            ),
          ),
        ],
      ),
    );
  }
}
