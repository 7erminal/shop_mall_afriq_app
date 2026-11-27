import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

/// Horizontal pill used to filter the catalog. Selected pill uses the brand gradient.
class CategoryChip extends StatelessWidget {
  final Category category;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ink = selected ? Colors.white : AppTheme.textPrimary;
    final bg = selected
        ? const LinearGradient(
            colors: [AppTheme.primary, AppTheme.primaryDeep],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : null;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        gradient: bg,
        color: selected ? null : AppTheme.cardBg,
        borderRadius: BorderRadius.circular(30),
        border: selected
            ? null
            : Border.all(color: AppTheme.divider, width: 1.2),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppTheme.primaryDark.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon(category.icon, size: 17, color: ink),
                const SizedBox(width: 7),
                Text(
                  category.name,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
