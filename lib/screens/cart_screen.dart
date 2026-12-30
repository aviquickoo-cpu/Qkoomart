import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/cart_item.dart';
import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../utils/formatters.dart';
import 'orders_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoCtrl = TextEditingController();
  String? _promoError;

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();
    final items = store.cart;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Material(
                  color: c.surfaceContainerLowest,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => store.setTab(0),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        size: 20,
                        color: c.onSurface,
                      ),
                    ),
                  ),
                ),
                Text(
                  'Cart (${store.cartCount})',
                  style: QuickooTheme.displayFont(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: c.onSurface,
                  ),
                ),
                Material(
                  color: c.surfaceContainerLowest,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _showSupportSheet(context),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Icon(
                        Icons.headset_mic_outlined,
                        size: 20,
                        color: c.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (items.isEmpty)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: c.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        size: 42,
                        color: c.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your cart is empty',
                      style: QuickooTheme.displayFont(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: c.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Explore flagship phones, ANC audio, and office hardware with Express 2h delivery.',
                      textAlign: TextAlign.center,
                      style: QuickooTheme.bodyFont(
                        fontSize: 13.5,
                        color: c.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () => store.setTab(1),
                      style: FilledButton.styleFrom(
                        backgroundColor: c.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusMd),
                        ),
                      ),
                      child: const Text('Browse Hardware'),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: [
                  // Delivery Address Card
                  _SurfaceCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: c.studioBlueSoft,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.location_on_outlined,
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
                                store.activeAddress.label,
                                style: QuickooTheme.bodyFont(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: c.success,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                store.activeAddress.line1,
                                style: QuickooTheme.displayFont(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: c.onSurface,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                store.activeAddress.etaWindow,
                                style: QuickooTheme.bodyFont(
                                  fontSize: 12,
                                  color: c.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () => _showAddressPicker(context, store),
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
                  ),

                  const SizedBox(height: 12),

                  // Cart Items
                  ...items.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _CartItemCard(item: item),
                      )),

                  // Promo Code Card
                  _SurfaceCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.local_offer_outlined,
                              size: 18,
                              color: c.studioBlue,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: store.promoCode.isNotEmpty
                                  ? Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: c.studioBlueSoft,
                                            borderRadius: BorderRadius.circular(
                                              QuickooTheme.radiusFull,
                                            ),
                                          ),
                                          child: Text(
                                            '${store.promoCode} applied (-${Formatters.inr(store.discountInr)})',
                                            style: QuickooTheme.bodyFont(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: c.studioBlue,
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : TextField(
                                      controller: _promoCtrl,
                                      textCapitalization:
                                          TextCapitalization.characters,
                                      style: QuickooTheme.bodyFont(
                                        fontSize: 13.5,
                                        color: c.onSurface,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'Promo code (try QUICKOO500)',
                                        hintStyle: QuickooTheme.bodyFont(
                                          fontSize: 13,
                                          color: c.onSurfaceVariant,
                                        ),
                                        border: InputBorder.none,
                                        isDense: true,
                                      ),
                                    ),
                            ),
                            if (store.promoCode.isNotEmpty)
                              TextButton(
                                onPressed: () {
                                  _promoCtrl.clear();
                                  setState(() => _promoError = null);
                                  store.clearPromoCode();
                                },
                                child: const Text('Remove'),
                              )
                            else
                              TextButton(
                                onPressed: () {
                                  final err =
                                      store.applyPromoCode(_promoCtrl.text);
                                  setState(() => _promoError = err);
                                },
                                style: TextButton.styleFrom(
                                  backgroundColor: c.studioBlueSoft,
                                  foregroundColor: c.studioBlue,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      QuickooTheme.radiusMd,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Apply',
                                  style: QuickooTheme.bodyFont(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: c.studioBlue,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        if (_promoError != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 28, bottom: 4),
                            child: Text(
                              _promoError!,
                              style: QuickooTheme.bodyFont(
                                fontSize: 11.5,
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Order Summary Card
                  _SurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order summary',
                          style: QuickooTheme.displayFont(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: c.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _SummaryRow(
                          label: 'Subtotal',
                          value: Formatters.inr(store.subtotalInr),
                        ),
                        const SizedBox(height: 8),
                        _SummaryRow(
                          label: 'Express Same-Day',
                          value: 'Free',
                          valueColor: c.success,
                          isMono: false,
                        ),
                        if (store.discountInr > 0) ...[
                          const SizedBox(height: 8),
                          _SummaryRow(
                            label: 'Promo (${store.promoCode})',
                            value: '-${Formatters.inr(store.discountInr)}',
                            valueColor: c.success,
                          ),
                        ],
                        const SizedBox(height: 8),
                        _SummaryRow(
                          label: 'GST (18% Included)',
                          value: Formatters.inr(store.includedGstInr),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            height: 1,
                            color: c.outlineVariant.withValues(alpha: 0.4),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total',
                              style: QuickooTheme.displayFont(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: c.onSurface,
                              ),
                            ),
                            Text(
                              Formatters.inr(store.totalInr),
                              style: QuickooTheme.monoFont(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: c.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Pay CTA
                  FilledButton.icon(
                    onPressed: () => _showCheckoutSheet(context, store),
                    icon: const Icon(Icons.lock_outline_rounded, size: 18),
                    label: Text(
                      'Pay ${Formatters.inr(store.totalInr)}',
                      style: QuickooTheme.monoFont(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: c.onPrimary,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: c.primary,
                      foregroundColor: c.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(QuickooTheme.radiusMd),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        size: 13,
                        color: c.onSurfaceVariant,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Encrypted Checkout · UPI, RuPay & Cards',
                        style: QuickooTheme.bodyFont(
                          fontSize: 11.5,
                          color: c.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 92),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showAddressPicker(BuildContext context, StoreState store) {
    final c = context.qColors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Delivery Address',
                style: QuickooTheme.displayFont(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: c.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(store.addresses.length, (idx) {
                final addr = store.addresses[idx];
                final selected = idx == store.selectedAddressIndex;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    selected
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    color: selected ? c.studioBlue : c.outline,
                  ),
                  title: Text(
                    addr.line1,
                    style: QuickooTheme.bodyFont(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: c.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    '${addr.city} · ${addr.etaWindow}',
                    style: QuickooTheme.bodyFont(
                      fontSize: 12,
                      color: c.onSurfaceVariant,
                    ),
                  ),
                  onTap: () {
                    store.selectAddress(idx);
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showCheckoutSheet(BuildContext context, StoreState store) {
    final c = context.qColors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Confirm Payment Method',
                    style: QuickooTheme.displayFont(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: c.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(store.paymentMethods.length, (idx) {
                    final pm = store.paymentMethods[idx];
                    final selected = idx == store.selectedPaymentIndex;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        selected
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: selected ? c.studioBlue : c.outline,
                      ),
                      title: Text(
                        pm.title,
                        style: QuickooTheme.bodyFont(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: c.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        pm.subtitle,
                        style: QuickooTheme.bodyFont(
                          fontSize: 12,
                          color: c.onSurfaceVariant,
                        ),
                      ),
                      onTap: () {
                        store.selectPaymentMethod(idx);
                        setSheetState(() {});
                      },
                    );
                  }),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        HapticFeedback.heavyImpact();
                        final order = store.placeOrder();
                        Navigator.pop(ctx);
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const OrdersScreen(),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Order ${order.orderNumber} confirmed! Dispatching via Express 2h.',
                            ),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: c.primary,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusMd),
                        ),
                      ),
                      child: Text(
                        'Authorize ${Formatters.inr(store.totalInr)}',
                        style: QuickooTheme.monoFont(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: c.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showSupportSheet(BuildContext context) {
    final c = context.qColors;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: c.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quickoo Studio Concierge',
              style: QuickooTheme.displayFont(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Hardware specialists are available 24/7 for Express 2h order updates, GST invoices, and Care+ claims.',
              style: QuickooTheme.bodyFont(
                fontSize: 13.5,
                color: c.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.phone_in_talk_outlined, color: c.studioBlue),
              title: const Text('Toll-Free Hardware Desk'),
              subtitle: const Text('1800-419-7842 (24/7)'),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.email_outlined, color: c.studioBlue),
              title: const Text('Priority Email Support'),
              subtitle: const Text('support@quickoomart.com'),
              onTap: () => Navigator.pop(ctx),
            ),
          ],
        ),
      ),
    );
  }
}

class _SurfaceCard extends StatelessWidget {
  const _SurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(14),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Container(
      padding: padding,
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
      child: child,
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.read<StoreState>();
    return _SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
            child: Image.asset(
              item.product.imageAsset,
              width: 72,
              height: 72,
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
                        item.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: QuickooTheme.displayFont(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: c.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      Formatters.inr(item.lineTotalInr),
                      style: QuickooTheme.monoFont(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: c.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '${item.variantLabel}  ·  ${item.product.colorName}${item.carePlusAdded ? ' + Care+' : ''}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: QuickooTheme.bodyFont(
                    fontSize: 12,
                    color: c.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'In stock',
                      style: QuickooTheme.bodyFont(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: c.success,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: c.surfaceContainerLow,
                        borderRadius:
                            BorderRadius.circular(QuickooTheme.radiusFull),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _StepperBtn(
                            icon: Icons.remove_rounded,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              store.decrementCartItem(item.key);
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              '${item.quantity}',
                              style: QuickooTheme.monoFont(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: c.onSurface,
                              ),
                            ),
                          ),
                          _StepperBtn(
                            icon: Icons.add_rounded,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              store.incrementCartItem(item.key);
                            },
                          ),
                        ],
                      ),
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

class _StepperBtn extends StatelessWidget {
  const _StepperBtn({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 16, color: c.onSurface),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isMono = true,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isMono;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: QuickooTheme.bodyFont(
            fontSize: 13.5,
            color: c.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: isMono
              ? QuickooTheme.monoFont(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? c.onSurface,
                )
              : QuickooTheme.bodyFont(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? c.onSurface,
                ),
        ),
      ],
    );
  }
}
