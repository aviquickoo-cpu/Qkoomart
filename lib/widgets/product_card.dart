import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../theme/quickoo_theme.dart';
import '../utils/formatters.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onQuickAdd,
    this.isWishlistStyle = false,
  });

  final Product product;
  final VoidCallback onTap;
  final VoidCallback onQuickAdd;
  final bool isWishlistStyle;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Material(
      color: c.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
        child: Container(
          decoration: BoxDecoration(
            color: c.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Hero(
                  tag: 'product-${product.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
                    child: Container(
                      color: c.surfaceContainerLow,
                      child: Image.asset(
                        product.imageAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                product.specTag,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: QuickooTheme.monoFont(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: c.onSurfaceVariant,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                product.shortName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: QuickooTheme.displayFont(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: c.onSurface,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      Formatters.inr(product.priceInr),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: QuickooTheme.monoFont(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: c.onSurface,
                      ),
                    ),
                  ),
                  Material(
                    color: c.surfaceContainerLow,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        HapticFeedback.lightImpact();
                        onQuickAdd();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(7),
                        child: Icon(
                          isWishlistStyle
                              ? Icons.add_shopping_cart_rounded
                              : Icons.add_rounded,
                          size: 18,
                          color: c.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
