enum OrderStatus {
  confirmed('Confirmed', 0),
  packed('Packed', 1),
  enRoute('En Route', 2),
  delivered('Delivered', 3);

  const OrderStatus(this.label, this.stepIndex);
  final String label;
  final int stepIndex;
}

class OrderLineItem {
  const OrderLineItem({
    required this.productId,
    required this.name,
    required this.variantSummary,
    required this.quantity,
    required this.priceInr,
    required this.imageAsset,
  });

  final String productId;
  final String name;
  final String variantSummary;
  final int quantity;
  final int priceInr;
  final String imageAsset;
}

class HardwareOrder {
  const HardwareOrder({
    required this.orderNumber,
    required this.status,
    required this.headline,
    required this.etaText,
    required this.dateLabel,
    required this.totalInr,
    required this.items,
    this.isExpress2h = true,
  });

  final String orderNumber;
  final OrderStatus status;
  final String headline;
  final String etaText;
  final String dateLabel;
  final int totalInr;
  final List<OrderLineItem> items;
  final bool isExpress2h;

  bool get isActive => status != OrderStatus.delivered;
}

class DeliveryAddress {
  const DeliveryAddress({
    required this.id,
    required this.label,
    required this.line1,
    required this.city,
    required this.etaWindow,
  });

  final String id;
  final String label;
  final String line1;
  final String city;
  final String etaWindow;
}

class SavedPaymentMethod {
  const SavedPaymentMethod({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
  });

  final String id;
  final String title;
  final String subtitle;
  final String type; // 'UPI' | 'Card' | 'NetBanking'
}
