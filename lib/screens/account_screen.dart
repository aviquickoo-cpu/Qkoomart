import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../utils/formatters.dart';
import '../widgets/product_card.dart';
import '../widgets/quickoo_app_bar.dart';
import 'orders_screen.dart';
import 'product_detail_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();
    final wishlist = store.wishlistProducts;
    final recentOrders = store.orders.take(2).toList();

    final initials = store.userName
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((e) => e.isNotEmpty ? e[0].toUpperCase() : '')
        .join();

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: QuickooTopBar(
              subtitle: 'Account & Wishlist',
              actionIcon: Icons.local_shipping_outlined,
              onActionTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const OrdersScreen()),
              ),
            ),
          ),

          // Profile Card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
              child: Container(
                padding: const EdgeInsets.all(16),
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
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: c.primary,
                          child: Text(
                            initials,
                            style: QuickooTheme.displayFont(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: c.onPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                store.userName,
                                style: QuickooTheme.displayFont(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: c.onSurface,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${store.userPhone} · ${store.userEmail}',
                                style: QuickooTheme.bodyFont(
                                  fontSize: 12,
                                  color: c.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: c.studioBlueSoft,
                                  borderRadius: BorderRadius.circular(
                                    QuickooTheme.radiusFull,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.verified_rounded,
                                      size: 13,
                                      color: c.studioBlue,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Quickoo Plus · Free 2h Metro',
                                      style: QuickooTheme.bodyFont(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: c.studioBlue,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _showEditProfile(context, store),
                          child: Text(
                            'Edit',
                            style: QuickooTheme.bodyFont(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: c.studioBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Divider(
                        height: 1,
                        color: c.outlineVariant.withValues(alpha: 0.35),
                      ),
                    ),
                    Row(
                      children: [
                        _StatCell(
                          value: '${store.orders.length + 9}',
                          label: 'Orders',
                        ),
                        _StatCell(
                          value: '${wishlist.length}',
                          label: 'Wishlist',
                        ),
                        _StatCell(
                          value: Formatters.inr(store.quickooCash),
                          label: 'Quickoo Cash',
                          valueColor: c.studioBlue,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Order History Preview
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order history',
                    style: QuickooTheme.displayFont(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const OrdersScreen()),
                    ),
                    child: Text(
                      'View all',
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
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            sliver: SliverList.separated(
              itemCount: recentOrders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final o = recentOrders[idx];
                return InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const OrdersScreen()),
                  ),
                  borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: c.surfaceContainerLowest,
                      borderRadius:
                          BorderRadius.circular(QuickooTheme.radiusLg),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusSm),
                          child: Image.asset(
                            o.items.first.imageAsset,
                            width: 44,
                            height: 44,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                o.isActive
                                    ? 'Courier En Route · Today 4:35 PM'
                                    : o.etaText,
                                style: QuickooTheme.bodyFont(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: o.isActive
                                      ? c.success
                                      : c.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                o.items.length > 1
                                    ? '${o.items.first.name} + ${o.items.length - 1} more'
                                    : o.headline,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: QuickooTheme.displayFont(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: c.onSurface,
                                ),
                              ),
                              Text(
                                '${o.orderNumber}  ·  ${Formatters.inr(o.totalInr)}',
                                style: QuickooTheme.monoFont(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w400,
                                  color: c.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: c.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Wishlist Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Wishlist',
                    style: QuickooTheme.displayFont(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  Text(
                    '${wishlist.length} saved items',
                    style: QuickooTheme.bodyFont(
                      fontSize: 12.5,
                      color: c.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (wishlist.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 22),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, idx) {
                    final prod = wishlist[idx];
                    return ProductCard(
                      product: prod,
                      isWishlistStyle: true,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(product: prod),
                        ),
                      ),
                      onQuickAdd: () {
                        store.addToCart(prod);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('${prod.shortName} moved to Cart'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      },
                    );
                  },
                  childCount: wishlist.length,
                ),
              ),
            ),

          // Account & Billing + Play Store Compliance
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Account & billing',
                    style: QuickooTheme.displayFont(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _AccountMenuTile(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'UPI & Saved Cards',
                    subtitle: 'aarav@okicici · HDFC •••• 4821',
                    onTap: () => _showInfoDialog(
                      context,
                      'Saved Payment Methods',
                      'Primary UPI: aarav@okicici\nPrimary Card: HDFC Regalia •••• 4821\n\nAll transactions are 256-bit TLS encrypted.',
                    ),
                  ),
                  _AccountMenuTile(
                    icon: Icons.location_on_outlined,
                    title: 'Delivery Addresses',
                    subtitle: '${store.addresses.length} saved Metro hubs',
                    onTap: () => _showInfoDialog(
                      context,
                      'Delivery Addresses',
                      store.addresses
                          .map((a) => '• ${a.line1}, ${a.city}')
                          .join('\n'),
                    ),
                  ),
                  _AccountMenuTile(
                    icon: Icons.receipt_long_outlined,
                    title: 'GST Invoice & Business',
                    subtitle: 'Claim 18% GST input credit',
                    trailingText:
                        store.gstin.isEmpty ? 'Add GSTIN' : store.gstin,
                    trailingColor: c.studioBlue,
                    onTap: () => _showGstinDialog(context, store),
                  ),
                  _AccountMenuTile(
                    icon: Icons.verified_user_outlined,
                    title: 'Quickoo Care+ Warranties',
                    subtitle: 'Coverage for accidental drops & screen',
                    trailingText: '1 active',
                    trailingColor: c.success,
                    onTap: () => _showInfoDialog(
                      context,
                      'Quickoo Care+ Warranties',
                      'Active Plan: iPhone 16 Pro (2 Years)\nStatus: Covered through Dec 2028\nZero-deductible screen & battery replacement.',
                    ),
                  ),
                  _AccountMenuTile(
                    icon: store.themeMode == ThemeMode.dark
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                    title: 'Studio Appearance',
                    subtitle: store.themeMode == ThemeMode.dark
                        ? 'Dark Obsidian Studio'
                        : 'Light Cool Mist',
                    trailingText:
                        store.themeMode == ThemeMode.dark ? 'Dark' : 'Light',
                    trailingColor: c.studioBlue,
                    onTap: () => store.setThemeMode(
                      store.themeMode == ThemeMode.dark
                          ? ThemeMode.light
                          : ThemeMode.dark,
                    ),
                  ),
                  _AccountMenuTile(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy & Data Safety',
                    subtitle: 'Google Play Data Safety & encryption disclosure',
                    onTap: () => _showInfoDialog(
                      context,
                      'Privacy Policy',
                      'Quickoo Mart collects only order, delivery address, and invoice details needed to fulfill hardware purchases. We never sell personal data. All network traffic uses HTTPS/TLS 1.3.',
                    ),
                  ),
                  _AccountMenuTile(
                    icon: Icons.gavel_outlined,
                    title: 'Terms & 7-Day Replacement Policy',
                    subtitle: 'Warranty, GST billing & studio returns',
                    onTap: () => _showInfoDialog(
                      context,
                      'Terms & Replacement Policy',
                      'All hardware is 100% sealed OEM stock with official manufacturer warranty. Sealed/DOA items qualify for 7-day Express pickup replacement.',
                    ),
                  ),
                  _AccountMenuTile(
                    icon: Icons.delete_outline_rounded,
                    title: 'Delete Account & Local Data',
                    subtitle: 'Erase saved cart, wishlist & preferences',
                    trailingText: 'Reset',
                    trailingColor: Theme.of(context).colorScheme.error,
                    onTap: () => _confirmDeleteData(context, store),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfile(BuildContext context, StoreState store) {
    final nameCtrl = TextEditingController(text: store.userName);
    final phoneCtrl = TextEditingController(text: store.userPhone);
    final emailCtrl = TextEditingController(text: store.userEmail);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Studio Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone'),
            ),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              store.updateProfile(
                name: nameCtrl.text,
                phone: phoneCtrl.text,
                email: emailCtrl.text,
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showGstinDialog(BuildContext context, StoreState store) {
    final ctrl = TextEditingController(text: store.gstin);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('GST Invoice & Business'),
        content: TextField(
          controller: ctrl,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: '15-Digit GSTIN',
            hintText: '29ABCDE1234F1Z5',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              store.setGstin(ctrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save GSTIN'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteData(BuildContext context, StoreState store) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Local Data?'),
        content: const Text(
          'This clears your saved cart, wishlist, GSTIN, and preferences from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              await store.resetAllLocalData();
              if (ctx.mounted) Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Local account data cleared.'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.value,
    required this.label,
    this.valueColor,
  });

  final String value;
  final String label;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: QuickooTheme.monoFont(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: valueColor ?? c.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: QuickooTheme.bodyFont(
              fontSize: 11.5,
              color: c.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountMenuTile extends StatelessWidget {
  const _AccountMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailingText,
    this.trailingColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? trailingText;
  final Color? trailingColor;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Icon(icon, size: 20, color: c.onSurface),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: QuickooTheme.bodyFont(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: c.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: QuickooTheme.bodyFont(
                          fontSize: 12,
                          color: c.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (trailingText != null)
                  Text(
                    trailingText!,
                    style: QuickooTheme.bodyFont(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: trailingColor ?? c.studioBlue,
                    ),
                  )
                else
                  Icon(
                    Icons.chevron_right_rounded,
                    color: c.onSurfaceVariant,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
