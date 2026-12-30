import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../widgets/product_card.dart';
import '../widgets/quickoo_app_bar.dart';
import 'product_detail_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  late final TextEditingController _searchCtrl;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController(
      text: context.read<StoreState>().searchQuery,
    );
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();
    final items = store.filteredProducts;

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

          // Active Search Input
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: TextField(
                controller: _searchCtrl,
                onChanged: store.setSearchQuery,
                style: QuickooTheme.bodyFont(fontSize: 14, color: c.onSurface),
                decoration: InputDecoration(
                  hintText: 'Search phones, Xerox, scanners, cases...',
                  hintStyle: QuickooTheme.bodyFont(
                    fontSize: 13.5,
                    color: c.onSurfaceVariant,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: c.studioBlue,
                  ),
                  suffixIcon: store.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () {
                            _searchCtrl.clear();
                            store.setSearchQuery('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: c.surfaceContainerLowest,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
                    borderSide: BorderSide(
                      color: c.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
                    borderSide: BorderSide(
                      color: c.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
                    borderSide: BorderSide(color: c.studioBlue, width: 1.5),
                  ),
                ),
              ),
            ),
          ),

          // Category Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: HardwareCategory.values.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final cat = HardwareCategory.values[idx];
                  final selected = store.selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat.label),
                    selected: selected,
                    onSelected: (_) => store.setCategory(cat),
                    showCheckmark: false,
                    labelStyle: QuickooTheme.bodyFont(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: selected ? c.onPrimary : c.onSurface,
                    ),
                    selectedColor: c.primary,
                    backgroundColor: c.surfaceContainerLowest,
                    side: BorderSide(
                      color: selected
                          ? c.primary
                          : c.outlineVariant.withValues(alpha: 0.5),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        QuickooTheme.radiusFull,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Count & In Stock Today toggle
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Showing ${items.length} hardware item${items.length == 1 ? '' : 's'}',
                    style: QuickooTheme.bodyFont(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: c.onSurfaceVariant,
                    ),
                  ),
                  GestureDetector(
                    onTap: store.toggleInStockOnly,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: store.inStockOnly
                            ? c.studioBlue
                            : c.studioBlueSoft,
                        borderRadius: BorderRadius.circular(
                          QuickooTheme.radiusFull,
                        ),
                        border: Border.all(color: c.studioBlueBorder),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bolt_rounded,
                            size: 14,
                            color: store.inStockOnly
                                ? Colors.white
                                : c.studioBlue,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'In Stock Today',
                            style: QuickooTheme.bodyFont(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: store.inStockOnly
                                  ? Colors.white
                                  : c.studioBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (items.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.devices_other_rounded,
                      size: 48,
                      color: c.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No matching hardware found',
                      style: QuickooTheme.displayFont(
                        fontSize: 17,
                        color: c.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Try clearing your search or switching back to All Tech.',
                      textAlign: TextAlign.center,
                      style: QuickooTheme.bodyFont(
                        fontSize: 13,
                        color: c.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        _searchCtrl.clear();
                        store.setSearchQuery('');
                        store.setCategory(HardwareCategory.all);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: c.primary,
                      ),
                      child: const Text('Reset Filters'),
                    ),
                  ],
                ),
              ),
            )
          else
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
                    final product = items[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        );
                      },
                      onQuickAdd: () {
                        store.addToCart(product);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content:
                                  Text('${product.shortName} added to Cart'),
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                      },
                    );
                  },
                  childCount: items.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
