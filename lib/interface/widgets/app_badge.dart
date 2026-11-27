import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

/// Icon in a frosted circle with an optional count badge (cart).
class AppBadge extends StatelessWidget {
  final IconData icon;
  final int count;
  final VoidCallback? onTap;

  const AppBadge({
    super.key,
    required this.icon,
    this.count = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.cardBg,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 22, color: AppTheme.textPrimary),
              if (count > 0)
                Positioned(
                  top: 6,
                  right: 5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.sale,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.cardBg, width: 1.5),
                    ),
                    constraints: const BoxConstraints(minWidth: 16),
                    child: Text(
                      count > 99 ? '99+' : '$count',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
