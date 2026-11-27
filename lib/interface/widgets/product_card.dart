import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

/// Masonry-friendly product tile with image, badges, rating and price.
class ProductCard extends StatefulWidget {
  final Product product;
  final double imageAspectRatio;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.imageAspectRatio = 0.72,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _fav = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final discount = p.discountPercent;

    return Material(
      color: AppTheme.cardBg,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'product-${p.id}',
                  child: AspectRatio(
                    aspectRatio: widget.imageAspectRatio,
                    child: ProductImage(
                      imageUrl: p.imageUrl ?? "",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // top-left badges
                Positioned(
                  left: 8,
                  top: 8,
                  child: Row(
                    children: [
                      if (discount >= 5)
                        _Pill(
                          text: '-${discount.round()}%',
                          bg: AppTheme.sale,
                          fg: Colors.white,
                        ),
                      if (p.badge != null && discount < 5) ...[
                        const SizedBox(width: 5),
                        _Pill(
                          text: p.badge!,
                          bg: AppTheme.primary,
                          fg: Colors.white,
                        ),
                      ],
                    ],
                  ),
                ),
                // wishlist
                Positioned(
                  right: 6,
                  top: 6,
                  child: _HeartButton(
                    active: _fav,
                    onTap: () => setState(() => _fav = !_fav),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: AppTheme.gold,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        Money.rating(p.rating ?? 0.0),
                        style: const TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          '${Money.intWithCommas(p.sold ?? 0)} sold',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11,
                            color: AppTheme.textHint,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          Money.formatCompact(p.price ?? 0),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryDark,
                          ),
                        ),
                      ),
                      if (p.oldPrice != null) ...[
                        const SizedBox(width: 6),
                        Text(
                          Money.formatCompact(p.oldPrice ?? 0),
                          style: const TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontSize: 11.5,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: AppTheme.textHint,
                            color: AppTheme.textHint,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const _Pill({required this.text, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: fg,
        ),
      ),
    );
  }
}

class _HeartButton extends StatelessWidget {
  final bool active;
  final VoidCallback onTap;

  const _HeartButton({required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.92),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 30,
          height: 30,
          child: Icon(
            active ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 16,
            color: active ? AppTheme.sale : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
