import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/order.dart';
import '../state/store_state.dart';
import '../theme/quickoo_theme.dart';
import '../utils/formatters.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final store = context.watch<StoreState>();
    final activeOrders = store.orders.where((o) => o.isActive).toList();
    final pastOrders = store.orders.where((o) => !o.isActive).toList();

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
          'Orders & Tracking',
          style: QuickooTheme.displayFont(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: c.onSurface,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          if (activeOrders.isNotEmpty) ...[
            Text(
              'Arriving today',
              style: QuickooTheme.displayFont(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            ...activeOrders.map((order) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _ActiveOrderCard(order: order),
                )),
          ],
          if (pastOrders.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Past orders',
              style: QuickooTheme.displayFont(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            ...pastOrders.map((order) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PastOrderCard(
                    order: order,
                    onReorder: () {
                      store.reorder(order);
                      Navigator.of(context).pop();
                    },
                  ),
                )),
          ],
        ],
      ),
    );
  }
}

class _ActiveOrderCard extends StatelessWidget {
  const _ActiveOrderCard({required this.order});

  final HardwareOrder order;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order  ${order.orderNumber}',
                      style: QuickooTheme.monoFont(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: c.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.headline,
                      style: QuickooTheme.displayFont(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: c.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.etaText,
                      style: QuickooTheme.bodyFont(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: c.success,
                      ),
                    ),
                  ],
                ),
              ),
              if (order.isExpress2h)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: c.studioBlue,
                    borderRadius:
                        BorderRadius.circular(QuickooTheme.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.local_shipping_outlined,
                        size: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Express\n2h',
                        textAlign: TextAlign.center,
                        style: QuickooTheme.bodyFont(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // 4-step Progress Tracker
          Row(
            children: List.generate(OrderStatus.values.length, (idx) {
              final st = OrderStatus.values[idx];
              final reached = idx <= order.status.stepIndex;
              final isCurrent = idx == order.status.stepIndex;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: idx == OrderStatus.values.length - 1 ? 0 : 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: reached ? c.studioBlue : c.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        st.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: QuickooTheme.bodyFont(
                          fontSize: 11,
                          fontWeight:
                              isCurrent ? FontWeight.w700 : FontWeight.w500,
                          color: isCurrent
                              ? c.studioBlue
                              : (reached ? c.onSurface : c.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 16),

          // Line Items
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(QuickooTheme.radiusSm),
                    child: Image.asset(
                      item.imageAsset,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: QuickooTheme.displayFont(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: c.onSurface,
                          ),
                        ),
                        Text(
                          item.variantSummary,
                          style: QuickooTheme.monoFont(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w400,
                            color: c.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    Formatters.inr(item.priceInr),
                    style: QuickooTheme.monoFont(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: c.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PastOrderCard extends StatelessWidget {
  const _PastOrderCard({
    required this.order,
    required this.onReorder,
  });

  final HardwareOrder order;
  final VoidCallback onReorder;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    final firstItem = order.items.first;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(QuickooTheme.radiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(QuickooTheme.radiusMd),
            child: Image.asset(
              firstItem.imageAsset,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      order.etaText,
                      style: QuickooTheme.bodyFont(
                        fontSize: 11.5,
                        color: c.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      Formatters.inr(order.totalInr),
                      style: QuickooTheme.monoFont(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: c.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  order.headline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: QuickooTheme.displayFont(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: c.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order ${order.orderNumber}',
                      style: QuickooTheme.monoFont(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w400,
                        color: c.onSurfaceVariant,
                      ),
                    ),
                    GestureDetector(
                      onTap: onReorder,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: c.studioBlueSoft,
                          borderRadius:
                              BorderRadius.circular(QuickooTheme.radiusFull),
                        ),
                        child: Text(
                          'Reorder',
                          style: QuickooTheme.bodyFont(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: c.studioBlue,
                          ),
                        ),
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
