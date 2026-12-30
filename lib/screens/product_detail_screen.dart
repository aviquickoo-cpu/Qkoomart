import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../utils/formatters.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedVariantIndex = 0;
  bool _carePlusSelected = false;

  @override
  void initState() {
    super.initState();
    // Default to 256GB if present (matching iPhone 16 Pro mockup)
    final idx256 = widget.product.variants
        .indexWhere((v) => v.label.contains('256'));
    if (idx256 >= 0) {
      _selectedVariantIndex = idx256;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();
    final product = widget.product;
    final isFav = store.isWishlisted(product.id);

    final activeVariant = product.variants.isNotEmpty
        ? product.variants[_selectedVariantIndex]
        : StorageVariant(label: product.colorName, priceInr: product.priceInr);

    final totalPrice = activeVariant.priceInr +
        (_carePlusSelected ? product.carePlusPriceInr : 0);

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: c.background,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Material(
            color: c.surfaceContainerLowest,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.of(context).pop(),
              child: Icon(Icons.arrow_back_rounded, color: c.onSurface, size: 20),
            ),
          ),
        ),
        title: Text(
          'Hardware Details',
          style: QuickooTheme.displayFont(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: c.onSurface,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Material(
              color: c.surfaceContainerLowest,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  HapticFeedback.selectionClick();
                  store.toggleWishlist(product.id);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Icon(
                    isFav
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFav ? c.accent : c.onSurface,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Hero Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: c.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Hero(
                    tag: 'product-${product.id}',
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(QuickooTheme.radiusMd),
                      child: AspectRatio(
                        aspectRatio: 1.15,
                        child: Image.asset(
                          product.imageAsset,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: c.success.withValues(alpha: 0.1),
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusFull),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bolt_rounded, size: 14, color: c.success),
                            const SizedBox(width: 4),
                            Text(
                              product.deliveryEta,
                              style: QuickooTheme.bodyFont(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: c.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: c.warning,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${product.rating}',
                            style: QuickooTheme.monoFont(
                              fontSize: 12.5,
                              color: c.onSurface,
                            ),
                          ),
                          Text(
                            ' (${product.reviewCount})',
                            style: QuickooTheme.bodyFont(
                              fontSize: 12,
                              color: c.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Title & Price
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    product.name,
                    style: QuickooTheme.displayFont(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: c.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  Formatters.inr(activeVariant.priceInr),
                  style: QuickooTheme.monoFont(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: c.studioBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              product.description,
              style: QuickooTheme.bodyFont(
                fontSize: 14,
                color: c.onSurfaceVariant,
                height: 1.45,
              ),
            ),

            const SizedBox(height: 20),

            // Variant / Storage Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product.category == HardwareCategory.phones
                      ? 'Storage'
                      : 'Configuration',
                  style: QuickooTheme.displayFont(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: c.onSurface,
                  ),
                ),
                Text(
                  product.colorName,
                  style: QuickooTheme.bodyFont(
                    fontSize: 12.5,
                    color: c.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: List.generate(product.variants.length, (idx) {
                final v = product.variants[idx];
                final selected = idx == _selectedVariantIndex;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: idx == product.variants.length - 1 ? 0 : 8,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selectedVariantIndex = idx);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: selected
                              ? c.primary
                              : c.surfaceContainerLowest,
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusMd),
                          border: Border.all(
                            color: selected
                                ? c.primary
                                : c.outlineVariant.withValues(alpha: 0.4),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          v.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: QuickooTheme.monoFont(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: selected ? c.onPrimary : c.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 16),

            // Quickoo Care+ Add-on
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _carePlusSelected = !_carePlusSelected);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: c.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
                  border: Border.all(
                    color: _carePlusSelected
                        ? c.studioBlue
                        : c.outlineVariant.withValues(alpha: 0.35),
                    width: _carePlusSelected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: c.studioBlueSoft,
                        borderRadius:
                            BorderRadius.circular(QuickooTheme.radiusMd),
                      ),
                      child: Icon(
                        Icons.verified_user_outlined,
                        color: c.studioBlue,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quickoo Care+ (2 Years)',
                            style: QuickooTheme.bodyFont(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: c.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Accidental drops, screen & battery replacement · +${Formatters.inr(product.carePlusPriceInr)}',
                            style: QuickooTheme.bodyFont(
                              fontSize: 12,
                              color: c.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      _carePlusSelected
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: _carePlusSelected ? c.studioBlue : c.outline,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Key Specifications
            Text(
              'Key specifications',
              style: QuickooTheme.displayFont(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: product.specs.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.35,
              ),
              itemBuilder: (context, idx) {
                final spec = product.specs[idx];
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceContainerLow,
                    borderRadius:
                        BorderRadius.circular(QuickooTheme.radiusMd),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        spec.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: QuickooTheme.bodyFont(
                          fontSize: 11.5,
                          color: c.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        spec.value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: QuickooTheme.monoFont(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: c.onSurface,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: c.surfaceContainerLowest,
            border: Border(
              top: BorderSide(
                color: c.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
          ),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: QuickooTheme.bodyFont(
                      fontSize: 12,
                      color: c.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    Formatters.inr(totalPrice),
                    style: QuickooTheme.monoFont(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: c.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    store.addToCart(
                      product,
                      variantLabel: activeVariant.label,
                      unitPriceInr: activeVariant.priceInr,
                      carePlusAdded: _carePlusSelected,
                    );
                    Navigator.of(context).pop();
                    store.setTab(2);
                  },
                  icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                  label: Text(
                    'Add to Cart',
                    style: QuickooTheme.bodyFont(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: c.onPrimary,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: c.primary,
                    foregroundColor: c.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(QuickooTheme.radiusMd),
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
