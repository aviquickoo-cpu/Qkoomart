import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/catalog_data.dart';
import '../models/product.dart';
import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../widgets/product_card.dart';
import '../widgets/quickoo_app_bar.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();

    final flagshipProducts = CatalogData.products
        .where((p) => !p.isOfficeEssential)
        .take(2)
        .toList();
    final officeProducts = CatalogData.products
        .where((p) => p.isOfficeEssential)
        .toList();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: QuickooTopBar(
              subtitle: 'Express · Metro 2h',
              actionIcon: Icons.favorite_border_rounded,
              badgeCount: store.wishlistIds.length,
              onActionTap: () => store.setTab(3),
            ),
          ),

          // Search bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
              child: GestureDetector(
                onTap: () => store.setTab(1),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
                    border: Border.all(
                      color: c.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, size: 20, color: c.studioBlue),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Search phones, audio, printers, cases...',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: QuickooTheme.bodyFont(
                            fontSize: 13.5,
                            color: c.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Icon(Icons.tune_rounded, size: 18, color: c.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Category Icon Tiles
          SliverToBoxAdapter(
            child: SizedBox(
              height: 86,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: HardwareCategory.values.length - 1,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, idx) {
                  final cat = HardwareCategory.values[idx + 1];
                  final isFirst = idx == 0;
                  return GestureDetector(
                    onTap: () => store.browseCategory(cat),
                    child: Column(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: isFirst
                                ? c.studioBlueSoft
                                : c.surfaceContainerLowest,
                            borderRadius:
                                BorderRadius.circular(QuickooTheme.radiusLg),
                            border: isFirst
                                ? Border.all(color: c.studioBlueBorder)
                                : null,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            cat.icon,
                            size: 22,
                            color: isFirst ? c.studioBlue : c.onSurface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          cat.label,
                          style: QuickooTheme.bodyFont(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: c.onSurface,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Studio Drop Hero Banner
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
              child: GestureDetector(
                onTap: () => _openProduct(context, CatalogData.products.first),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(QuickooTheme.radiusXl),
                  child: SizedBox(
                    height: 270,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/hero_flagship_drop.jpg',
                          fit: BoxFit.cover,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.15),
                                const Color(0xFF002731).withValues(alpha: 0.92),
                              ],
                              stops: const [0.35, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 14,
                          left: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: c.accent,
                              borderRadius: BorderRadius.circular(
                                QuickooTheme.radiusFull,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.local_fire_department_rounded,
                                  size: 13,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Studio Drop',
                                  style: QuickooTheme.bodyFont(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 16,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Flagship\nPro Series',
                                      style: QuickooTheme.displayFont(
                                        fontSize: 26,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        height: 1.08,
                                        letterSpacing: -0.4,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '256GB Titanium + ANC Buds · Save ₹10,000',
                                      style: QuickooTheme.bodyFont(
                                        fontSize: 12,
                                        color: Colors.white.withValues(alpha: 0.85),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              ElevatedButton(
                                onPressed: () => _openProduct(
                                  context,
                                  CatalogData.products.first,
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF003441),
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 11,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      QuickooTheme.radiusFull,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Shop Drop',
                                  style: QuickooTheme.bodyFont(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF003441),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Flagship Audio & Phones Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Flagship Audio & Phones',
                    style: QuickooTheme.displayFont(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => store.browseCategory(HardwareCategory.all),
                    child: Text(
                      'See all',
                      style: QuickooTheme.bodyFont(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: c.studioBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = flagshipProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => _openProduct(context, product),
                    onQuickAdd: () => _quickAdd(context, store, product),
                  );
                },
                childCount: flagshipProducts.length,
              ),
            ),
          ),

          // Office & Essentials Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Office & Essentials',
                    style: QuickooTheme.displayFont(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  Text(
                    'Same-day dispatch',
                    style: QuickooTheme.bodyFont(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: c.success,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = officeProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => _openProduct(context, product),
                    onQuickAdd: () => _quickAdd(context, store, product),
                  );
                },
                childCount: officeProducts.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openProduct(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(product: product),
      ),
    );
  }

  void _quickAdd(BuildContext context, StoreState store, Product product) {
    store.addToCart(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.shortName} added to Cart'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'View Cart',
            onPressed: () => store.setTab(2),
          ),
        ),
      );
  }
}
